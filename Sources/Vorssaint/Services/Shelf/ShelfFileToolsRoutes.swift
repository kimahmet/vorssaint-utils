// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AppKit
import ImageIO
import UniformTypeIdentifiers

/// What runs a File Tools route: macOS itself, or a program the user already
/// installed. Nothing is ever downloaded; a route whose program is missing
/// stays in the menu, disabled.
enum ShelfFileEngine: Equatable {
    case system, ffmpeg, libreOffice

    /// Product names, the same in every language.
    var displayName: String {
        switch self {
        case .system: return "macOS"
        case .ffmpeg: return "FFmpeg"
        case .libreOffice: return "LibreOffice"
        }
    }
}

/// Programs found at the fixed places Homebrew and MacPorts put them, or the
/// LibreOffice app wherever Launch Services knows it. PATH is never searched,
/// so nothing the shell happens to resolve runs.
struct ShelfInstalledTools: Equatable {
    var ffmpeg: URL?
    var libreOffice: URL?

    static let ffmpegPaths = ["/opt/homebrew/bin/ffmpeg", "/usr/local/bin/ffmpeg", "/opt/local/bin/ffmpeg"]
    static let libreOfficePaths = ["/Applications/LibreOffice.app/Contents/MacOS/soffice",
                                   "/opt/homebrew/bin/soffice", "/opt/local/bin/soffice"]

    /// Where Launch Services has the LibreOffice app, in any folder.
    static func registeredLibreOffice() -> String? {
        NSWorkspace.shared.urlForApplication(withBundleIdentifier: "org.libreoffice.script")?
            .appendingPathComponent("Contents/MacOS/soffice").path
    }

    static func detect(isExecutable: (String) -> Bool = FileManager.default.isExecutableFile(atPath:),
                       registeredLibreOffice: () -> String? = registeredLibreOffice) -> Self {
        func first(_ paths: [String]) -> URL? { paths.first(where: isExecutable).map { URL(fileURLWithPath: $0) } }
        return Self(ffmpeg: first(ffmpegPaths),
                    libreOffice: first((registeredLibreOffice().map { [$0] } ?? []) + libreOfficePaths))
    }

    func executable(for engine: ShelfFileEngine) -> URL? {
        switch engine {
        case .system: return nil
        case .ffmpeg: return ffmpeg
        case .libreOffice: return libreOffice
        }
    }

    func has(_ engine: ShelfFileEngine) -> Bool { engine == .system || executable(for: engine) != nil }
}

/// The formats each kind reads and writes beyond the ones the Media tools
/// and AVFoundation cover, and which engine each route needs.
enum ShelfFileRoutes {
    /// What `textutil` reads and writes.
    static let textDocuments = ["txt", "rtf", "rtfd", "html", "doc", "docx", "odt", "wordml", "webarchive"]
    static let spreadsheets = ["xlsx", "xls", "ods", "csv"]
    static let presentations = ["pptx", "ppt", "odp"]
    static let subtitles = ["srt", "vtt"]
    /// What the system's libarchive `tar` extracts.
    static let archives = ["zip", "tar", "gz", "tgz", "bz2", "xz", "rar", "7z"]
    static let archiveTargets = ["zip", "tar", "tgz"]
    /// Formats AVFoundation neither reads nor writes.
    static let ffmpegAudio = ["mp3", "ogg", "opus", "wma"]
    static let ffmpegVideo = ["mkv", "webm", "avi", "wmv"]
    /// Written by ImageIO alone; WebP has no system encoder.
    static let systemImageTargets = ["tiff", "bmp"]

    static var documents: [String] { textDocuments + spreadsheets + presentations }

    /// AVIF is written by ImageIO only on releases that ship the encoder.
    static let writesAVIF = ((CGImageDestinationCopyTypeIdentifiers() as? [String]) ?? [])
        .contains("public.avif")

    static func kind(forExtension ext: String) -> ShelfFileKind? {
        if documents.contains(ext) { return .document }
        if subtitles.contains(ext) { return .subtitle }
        if archives.contains(ext) { return .archive }
        if ffmpegAudio.contains(ext) { return .audio }
        if ffmpegVideo.contains(ext) { return .video }
        return nil
    }

    /// Whether any source needs FFmpeg just to be read.
    static func needsFFmpegToRead(_ sources: Set<String>) -> Bool {
        !sources.isDisjoint(with: ffmpegVideo) || !sources.isDisjoint(with: ffmpegAudio.filter { $0 != "mp3" })
    }

    static func documentTargets(for sources: Set<String>) -> [String] {
        if sources.isSubset(of: Set(textDocuments)) { return textDocuments + ["pdf"] }
        if sources.isSubset(of: Set(spreadsheets)) { return spreadsheets + ["pdf"] }
        if sources.isSubset(of: Set(presentations)) { return ["pdf"] }
        return ["pdf"]
    }

    /// The engine one conversion needs. Everything else runs on macOS.
    static func engine(for tool: ShelfFileTool, kind: ShelfFileKind, sources: Set<String>) -> ShelfFileEngine {
        guard case let .convert(target) = tool else { return .system }
        switch kind {
        case .image:
            if target == "webp" || (target == "avif" && !writesAVIF) { return .ffmpeg }
            return .system
        case .audio:
            return ffmpegAudio.contains(target) || needsFFmpegToRead(sources) ? .ffmpeg : .system
        case .video:
            return ffmpegVideo.contains(target) || needsFFmpegToRead(sources) ? .ffmpeg : .system
        case .document:
            let textutil = sources.isSubset(of: Set(textDocuments)) && (textDocuments + ["pdf"]).contains(target)
            return textutil ? .system : .libreOffice
        case .pdf, .subtitle, .archive, .other:
            return .system
        }
    }

    static func engine(for tool: ShelfFileTool, inputs: [URL]) -> ShelfFileEngine {
        guard let first = inputs.first else { return .system }
        return engine(for: tool, kind: ShelfFileKind(fileExtension: first.pathExtension),
                      sources: Set(inputs.map { ShelfFileToolsSupport.normalizedExtension($0.pathExtension) }))
    }
}
