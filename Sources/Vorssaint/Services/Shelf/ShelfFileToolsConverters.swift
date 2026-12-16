// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AppKit
import CoreText
import ImageIO
import UniformTypeIdentifiers

/// The File Tools routes that run a program: the system's own `textutil`,
/// `tar` and `ditto`, or FFmpeg and LibreOffice when the user installed them.
/// Inputs are always absolute paths, so no name is read as an option.
extension ShelfFileToolsSupport {
    /// Runs a program with an argument list, never through a shell, and stops
    /// it when the job is cancelled.
    static func runTool(_ executable: URL, _ arguments: [String], job: ShelfFileToolsJob) throws {
        let process = Process()
        process.executableURL = executable
        process.arguments = arguments
        process.standardInput = FileHandle.nullDevice
        process.standardOutput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice
        // terminate() raises on a process that never launched.
        try job.running(stoppable: { if process.isRunning { process.terminate() } }) {
            try process.run()
            process.waitUntilExit()
        }
        try job.check()
        guard process.terminationReason == .exit, process.terminationStatus == 0 else {
            throw ShelfFileToolsError.unsupported
        }
    }

    static func runConversion(_ input: URL, to output: URL, engine: ShelfFileEngine,
                              installed: ShelfInstalledTools, job: ShelfFileToolsJob) throws {
        let target = output.pathExtension.lowercased()
        switch engine {
        case .ffmpeg:
            guard let ffmpeg = installed.ffmpeg else { throw ShelfFileToolsError.toolMissing }
            try runTool(ffmpeg, ["-nostdin", "-hide_banner", "-loglevel", "error", "-y", "-i", input.path,
                                 output.path], job: job)
        case .libreOffice:
            guard let soffice = installed.libreOffice else { throw ShelfFileToolsError.toolMissing }
            try convertWithLibreOffice(soffice, input, to: output, job: job)
        case .system:
            switch ShelfFileKind(fileExtension: input.pathExtension) {
            case .document where target == "pdf":
                try printDocument(input, to: output, job: job)
            case .document:
                try runTool(URL(fileURLWithPath: "/usr/bin/textutil"),
                            ["-convert", target, "-output", output.path, input.path], job: job)
            case .subtitle:
                try convertSubtitles(input, to: output)
            case .archive:
                try convertArchive(input, to: output, job: job)
            case .image:
                try convertImage(input, to: output)
            default:
                throw ShelfFileToolsError.unsupported
            }
        }
    }

    /// LibreOffice names its output after the input inside a folder, and uses
    /// a profile of its own so a running LibreOffice does not swallow the job.
    private static func convertWithLibreOffice(_ soffice: URL, _ input: URL, to output: URL,
                                               job: ShelfFileToolsJob) throws {
        let work = FileManager.default.temporaryDirectory
            .appendingPathComponent("vorssaint-office-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: work, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: work) }
        let profile = work.appendingPathComponent("profile", isDirectory: true)
        try runTool(soffice, ["-env:UserInstallation=\(profile.absoluteString)", "--headless", "--norestore",
                              "--convert-to", output.pathExtension, "--outdir", work.path, input.path], job: job)
        let produced = work.appendingPathComponent(input.deletingPathExtension().lastPathComponent)
            .appendingPathExtension(output.pathExtension)
        guard FileManager.default.fileExists(atPath: produced.path) else { throw ShelfFileToolsError.unsupported }
        try FileManager.default.moveItem(at: produced, to: output)
    }

    /// A text document as paged PDF, US Letter with one-inch margins. textutil
    /// turns every format it reads into RTF first, because loading HTML into
    /// an attributed string needs the main thread and RTF does not.
    static func printDocument(_ input: URL, to output: URL, job: ShelfFileToolsJob) throws {
        let rtf = FileManager.default.temporaryDirectory
            .appendingPathComponent("vorssaint-print-\(UUID().uuidString).rtf")
        defer { try? FileManager.default.removeItem(at: rtf) }
        try runTool(URL(fileURLWithPath: "/usr/bin/textutil"),
                    ["-convert", "rtf", "-output", rtf.path, input.path], job: job)
        guard let text = try? NSAttributedString(url: rtf, options: [.documentType: NSAttributedString.DocumentType.rtf],
                                                 documentAttributes: nil) else { throw ShelfFileToolsError.unsupported }
        var page = CGRect(x: 0, y: 0, width: 612, height: 792)
        guard let context = CGContext(output as CFURL, mediaBox: &page, nil) else { throw ShelfFileToolsError.unsupported }
        let framesetter = CTFramesetterCreateWithAttributedString(text)
        let path = CGPath(rect: page.insetBy(dx: 72, dy: 72), transform: nil)
        var start = 0
        repeat {
            try job.check()
            context.beginPDFPage(nil)
            let frame = CTFramesetterCreateFrame(framesetter, CFRange(location: start, length: 0), path, nil)
            CTFrameDraw(frame, context)
            context.endPDFPage()
            let shown = CTFrameGetVisibleStringRange(frame).length
            // A frame that fits nothing (an image too tall) would loop forever.
            guard shown > 0 else { break }
            start += shown
        } while start < text.length
        context.closePDF()
    }

    /// TIFF, BMP and AVIF straight from ImageIO, with the orientation kept.
    static func convertImage(_ input: URL, to output: URL) throws {
        guard let source = CGImageSourceCreateWithURL(input as CFURL, nil), CGImageSourceGetCount(source) > 0,
              let type = UTType(filenameExtension: output.pathExtension),
              let destination = CGImageDestinationCreateWithURL(output as CFURL, type.identifier as CFString, 1, nil)
        else { throw ShelfFileToolsError.unsupported }
        CGImageDestinationAddImageFromSource(destination, source, 0, nil)
        guard CGImageDestinationFinalize(destination) else { throw ShelfFileToolsError.unsupported }
    }

    // MARK: - Archives

    /// Unpacks with the system's libarchive `tar`, which reads ZIP, RAR and 7z
    /// as well as tarballs.
    static func extractArchive(_ input: URL, into folder: URL, job: ShelfFileToolsJob) throws {
        // shortcut: a lone .gz that is not a tarball fails; gunzip would handle it.
        try runTool(URL(fileURLWithPath: "/usr/bin/tar"), ["-xf", input.path, "-C", folder.path], job: job)
    }

    private static func convertArchive(_ input: URL, to output: URL, job: ShelfFileToolsJob) throws {
        let work = FileManager.default.temporaryDirectory
            .appendingPathComponent("vorssaint-archive-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: work, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: work) }
        try extractArchive(input, into: work, job: job)
        switch output.pathExtension.lowercased() {
        case "zip":
            try runTool(URL(fileURLWithPath: "/usr/bin/ditto"),
                        ["-c", "-k", "--sequesterRsrc", work.path, output.path], job: job)
        case "tgz":
            try runTool(URL(fileURLWithPath: "/usr/bin/tar"), ["-czf", output.path, "-C", work.path, "."], job: job)
        default:
            try runTool(URL(fileURLWithPath: "/usr/bin/tar"), ["-cf", output.path, "-C", work.path, "."], job: job)
        }
    }

    // MARK: - Subtitles

    static func convertSubtitles(_ input: URL, to output: URL) throws {
        guard let data = try? Data(contentsOf: input) else { throw ShelfFileToolsError.unsupported }
        let text = String(decoding: data, as: UTF8.self)
        try subtitles(text, to: output.pathExtension.lowercased()).write(to: output, atomically: false, encoding: .utf8)
    }

    /// SubRip and WebVTT differ in the header, cue numbers and the decimal
    /// mark of their times; plain text keeps the spoken lines alone.
    static func subtitles(_ text: String, to target: String) -> String {
        let blocks = text.replacingOccurrences(of: "\r\n", with: "\n")
            .components(separatedBy: "\n\n")
            .map { $0.trimmingCharacters(in: .newlines) }
            .filter { !$0.isEmpty }
        var cues: [(time: String, lines: [String])] = []
        for block in blocks {
            let lines = block.components(separatedBy: "\n")
            guard let timeIndex = lines.firstIndex(where: { $0.contains("-->") }) else { continue }
            // Cue settings such as "align:start" follow the end time in WebVTT.
            let parts = lines[timeIndex].components(separatedBy: "-->")
            let start = parts[0].trimmingCharacters(in: .whitespaces)
            let end = parts[1].trimmingCharacters(in: .whitespaces).components(separatedBy: " ")[0]
            cues.append(("\(start) --> \(end)", Array(lines[(timeIndex + 1)...])))
        }
        func time(_ value: String, mark: String) -> String {
            let other = mark == "," ? "." : ","
            return value.components(separatedBy: " --> ").map { part in
                var part = part.replacingOccurrences(of: other, with: mark)
                if part.filter({ $0 == ":" }).count == 1 { part = "00:" + part }
                return part
            }.joined(separator: " --> ")
        }
        switch target {
        case "srt":
            return cues.enumerated().map { index, cue in
                "\(index + 1)\n\(time(cue.time, mark: ","))\n\(cue.lines.joined(separator: "\n"))"
            }.joined(separator: "\n\n") + "\n"
        case "vtt":
            return "WEBVTT\n\n" + cues.map { "\(time($0.time, mark: "."))\n\($0.lines.joined(separator: "\n"))" }
                .joined(separator: "\n\n") + "\n"
        default:
            return cues.flatMap(\.lines).joined(separator: "\n") + "\n"
        }
    }
}
