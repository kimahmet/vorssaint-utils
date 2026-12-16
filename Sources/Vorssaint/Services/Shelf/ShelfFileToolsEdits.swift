// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AVFoundation
import CoreImage
import ImageIO
import UniformTypeIdentifiers

/// One-step edits that need no editor window: photo looks, a collage, video
/// snapshots and a waveform picture. Core Image, ImageIO and AVFoundation only.
extension ShelfFileToolsSupport {
    /// Formats an edited photo keeps; any other source is written as PNG.
    static func editedImageExtension(for input: URL) -> String {
        let source = normalizedExtension(input.pathExtension)
        return ["jpg", "png", "heic", "tiff"].contains(source) ? source : "png"
    }

    /// The image the way it is shown, with its orientation tag applied.
    private static func orientedImage(_ input: URL) throws -> CIImage {
        guard let image = CIImage(contentsOf: input, options: [.applyOrientationProperty: true]) else {
            throw ShelfFileToolsError.unsupported
        }
        return image
    }

    private static func write(_ image: CGImage, to output: URL, fileExtension: String) throws {
        let type = UTType(filenameExtension: fileExtension) ?? .png
        guard let destination = CGImageDestinationCreateWithURL(output as CFURL, type.identifier as CFString, 1, nil)
        else { throw ShelfFileToolsError.unsupported }
        CGImageDestinationAddImage(destination, image,
                                   [kCGImageDestinationLossyCompressionQuality: 0.9] as CFDictionary)
        guard CGImageDestinationFinalize(destination) else { throw ShelfFileToolsError.unsupported }
    }

    /// Applies Core Image's own automatic fixes (exposure, color, red eye),
    /// or the Noir look for black and white.
    static func editPhoto(_ input: URL, to output: URL, blackAndWhite: Bool) throws {
        var image = try orientedImage(input)
        if blackAndWhite {
            guard let noir = CIFilter(name: "CIPhotoEffectNoir") else { throw ShelfFileToolsError.unsupported }
            noir.setValue(image, forKey: kCIInputImageKey)
            image = noir.outputImage ?? image
        } else {
            for filter in image.autoAdjustmentFilters() {
                filter.setValue(image, forKey: kCIInputImageKey)
                image = filter.outputImage ?? image
            }
        }
        guard let rendered = CIContext().createCGImage(image, from: image.extent) else {
            throw ShelfFileToolsError.unsupported
        }
        try write(rendered, to: output, fileExtension: output.pathExtension)
    }

    static let collageCell = 800
    static let collageGap = 16

    /// Columns and rows of the most square grid that holds `count` pictures.
    static func collageGrid(count: Int) -> (columns: Int, rows: Int) {
        guard count > 0 else { return (0, 0) }
        let columns = Int(Double(count).squareRoot().rounded(.up))
        return (columns, (count + columns - 1) / columns)
    }

    /// Lays the images out in a white grid, each fitted into its square cell.
    static func makeCollage(_ inputs: [URL], to output: URL, job: ShelfFileToolsJob) throws {
        let (columns, rows) = collageGrid(count: inputs.count)
        let cell = collageCell, gap = collageGap
        let width = columns * cell + (columns + 1) * gap
        let height = rows * cell + (rows + 1) * gap
        guard columns > 0,
              let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
                                      space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            throw ShelfFileToolsError.unsupported
        }
        context.setFillColor(CGColor(gray: 1, alpha: 1))
        context.fill(CGRect(x: 0, y: 0, width: width, height: height))
        let renderer = CIContext()
        for (index, input) in inputs.enumerated() {
            try job.check()
            let image = try orientedImage(input)
            guard let picture = renderer.createCGImage(image, from: image.extent) else {
                throw ShelfFileToolsError.unsupported
            }
            let scale = min(Double(cell) / Double(picture.width), Double(cell) / Double(picture.height))
            let size = CGSize(width: Double(picture.width) * scale, height: Double(picture.height) * scale)
            let column = index % columns, row = index / columns
            // Core Graphics counts rows from the bottom; the first picture goes top left.
            let originX = Double(gap + column * (cell + gap)) + (Double(cell) - size.width) / 2
            let originY = Double(height - (row + 1) * (cell + gap)) + (Double(cell) - size.height) / 2
            context.interpolationQuality = .high
            context.draw(picture, in: CGRect(origin: CGPoint(x: originX, y: originY), size: size))
        }
        guard let collage = context.makeImage() else { throw ShelfFileToolsError.unsupported }
        try write(collage, to: output, fileExtension: "jpg")
    }

    static let snapshotCount = 6

    /// Evenly spaced moments of a clip, never its very first or last frame.
    static func snapshotTimes(duration: Double, count: Int = snapshotCount) -> [Double] {
        guard duration > 0, count > 0 else { return [] }
        return (1...count).map { duration * Double($0) / Double(count + 1) }
    }

    /// Saves `snapshotCount` PNG frames of the clip into the folder.
    static func saveSnapshots(_ input: URL, into folder: URL, job: ShelfFileToolsJob) throws {
        let asset = AVURLAsset(url: input)
        let generator = AVAssetImageGenerator(asset: asset)
        generator.appliesPreferredTrackTransform = true
        generator.requestedTimeToleranceBefore = .zero
        generator.requestedTimeToleranceAfter = .zero
        let base = MediaSupport.sanitizedFileBaseName(MediaSupport.visibleOutputBaseName(for: input),
                                                      uniquenessSuffixByteReservation: 4)
        let duration = try wait { try await asset.load(.duration).seconds }
        let times = snapshotTimes(duration: duration.isFinite ? duration : 0)
        guard !times.isEmpty else { throw ShelfFileToolsError.noVideoTrack }
        for (index, seconds) in times.enumerated() {
            try job.check()
            let time = CMTime(seconds: seconds, preferredTimescale: 600)
            let frame = try wait { try await generator.image(at: time).image }
            try write(frame, to: folder.appendingPathComponent("\(base) \(index + 1).png"), fileExtension: "png")
        }
    }

    /// Runs async AVFoundation work from a tool's background thread.
    private static func wait<T>(_ work: @escaping @Sendable () async throws -> T) throws -> T {
        let semaphore = DispatchSemaphore(value: 0)
        nonisolated(unsafe) var result: Result<T, Error>?
        Task.detached {
            do { result = .success(try await work()) } catch { result = .failure(error) }
            semaphore.signal()
        }
        semaphore.wait()
        guard let result else { throw ShelfFileToolsError.unsupported }
        do { return try result.get() } catch { throw ShelfFileToolsError.noVideoTrack }
    }

    static let waveformSize = (width: 1600, height: 400)

    /// The loudest sample of each of `columns` equal stretches, 0...1.
    static func waveformPeaks(of input: URL, columns: Int, job: ShelfFileToolsJob) throws -> [Float] {
        guard let file = try? AVAudioFile(forReading: input), file.length > 0, columns > 0,
              let buffer = AVAudioPCMBuffer(pcmFormat: file.processingFormat, frameCapacity: 1 << 16) else {
            throw ShelfFileToolsError.unsupported
        }
        var peaks = [Float](repeating: 0, count: columns)
        let perColumn = max(1, Double(file.length) / Double(columns))
        var position: AVAudioFramePosition = 0
        while position < file.length {
            try job.check()
            try file.read(into: buffer)
            guard buffer.frameLength > 0, let channels = buffer.floatChannelData else { break }
            for channel in 0..<Int(buffer.format.channelCount) {
                let samples = channels[channel]
                for frame in 0..<Int(buffer.frameLength) {
                    let column = min(columns - 1, Int(Double(position + AVAudioFramePosition(frame)) / perColumn))
                    peaks[column] = max(peaks[column], abs(samples[frame]))
                }
            }
            position += AVAudioFramePosition(buffer.frameLength)
        }
        return peaks.map { min($0, 1) }
    }

    /// Draws the waveform as mirrored bars on a transparent PNG.
    static func drawWaveform(_ input: URL, to output: URL, job: ShelfFileToolsJob) throws {
        let (width, height) = waveformSize
        let bar = 4
        let peaks = try waveformPeaks(of: input, columns: width / bar, job: job)
        guard let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
                                      space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            throw ShelfFileToolsError.unsupported
        }
        // The system accent blue, fixed so the picture is the same in light and dark mode.
        context.setFillColor(CGColor(srgbRed: 0, green: 0.48, blue: 1, alpha: 1))
        let middle = Double(height) / 2
        for (index, peak) in peaks.enumerated() {
            let half = max(1, Double(peak) * middle * 0.95)
            context.fill(CGRect(x: Double(index * bar), y: middle - half, width: Double(bar - 1), height: half * 2))
        }
        guard let image = context.makeImage() else { throw ShelfFileToolsError.unsupported }
        try write(image, to: output, fileExtension: "png")
    }
}
