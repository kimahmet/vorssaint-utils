// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AVFoundation

/// Volume and channel changes, done with AVAudioFile alone.
extension ShelfFileToolsSupport {
    /// The loudest sample after normalizing: -1 dBFS, which leaves room for
    /// a lossy encoder's overshoot.
    static let normalizedPeak: Float = 0.891

    /// Formats AVAudioFile writes; anything else (MP3) is written as M4A.
    static func processedAudioExtension(for input: URL) -> String {
        let source = normalizedExtension(input.pathExtension)
        return ["m4a", "wav", "aiff", "flac", "caf"].contains(source) ? source : "m4a"
    }

    /// Rewrites the audio with every sample scaled to `gain` and mixed down
    /// or up to `channels`, or the source's channels when nil.
    static func rewriteAudio(_ input: URL, to output: URL, channels: AVAudioChannelCount?,
                             normalize: Bool, job: ShelfFileToolsJob) throws {
        do {
            let gain = normalize ? normalizedPeak / max(try peak(of: input, job: job), 0.000_1) : 1
            let source = try AVAudioFile(forReading: input)
            let inFormat = source.processingFormat
            let count = channels ?? inFormat.channelCount
            guard let outFormat = AVAudioFormat(standardFormatWithSampleRate: inFormat.sampleRate, channels: count),
                  let inBuffer = AVAudioPCMBuffer(pcmFormat: inFormat, frameCapacity: 32_768),
                  let outBuffer = AVAudioPCMBuffer(pcmFormat: outFormat, frameCapacity: 32_768) else {
                throw ShelfFileToolsError.unsupported
            }
            let bitDepth = Int(source.fileFormat.streamDescription.pointee.mBitsPerChannel)
            let settings = audioSettings(fileExtension: output.pathExtension, sampleRate: inFormat.sampleRate,
                                         channels: count, sourceBitDepth: bitDepth)
            // The file is finished when it is released at the end of this scope.
            let destination = try AVAudioFile(forWriting: output, settings: settings,
                                              commonFormat: .pcmFormatFloat32, interleaved: false)
            while source.framePosition < source.length {
                try job.check()
                try source.read(into: inBuffer)
                let frames = Int(inBuffer.frameLength)
                guard frames > 0, let from = inBuffer.floatChannelData, let to = outBuffer.floatChannelData else { break }
                let inCount = Int(inFormat.channelCount)
                for frame in 0..<frames {
                    var mix: Float = 0
                    for channel in 0..<inCount { mix += from[channel][frame] }
                    mix /= Float(inCount)
                    for channel in 0..<Int(count) {
                        // Same channel count keeps each channel; a change mixes them.
                        let value = Int(count) == inCount ? from[channel][frame] : mix
                        to[channel][frame] = value * gain
                    }
                }
                outBuffer.frameLength = AVAudioFrameCount(frames)
                try destination.write(from: outBuffer)
            }
        } catch is CancellationError {
            throw CancellationError()
        } catch let error as ShelfFileToolsError {
            throw error
        } catch {
            throw ShelfFileToolsError.unsupported
        }
    }

    static func peak(of input: URL, job: ShelfFileToolsJob) throws -> Float {
        let source = try AVAudioFile(forReading: input)
        guard let buffer = AVAudioPCMBuffer(pcmFormat: source.processingFormat, frameCapacity: 32_768) else {
            throw ShelfFileToolsError.unsupported
        }
        var loudest: Float = 0
        while source.framePosition < source.length {
            try job.check()
            try source.read(into: buffer)
            guard buffer.frameLength > 0, let data = buffer.floatChannelData else { break }
            for channel in 0..<Int(buffer.format.channelCount) {
                for frame in 0..<Int(buffer.frameLength) { loudest = max(loudest, abs(data[channel][frame])) }
            }
        }
        return loudest
    }

    /// Copies the streams untouched into a file without the source's title,
    /// author, location or other metadata.
    static func stripMediaMetadata(_ input: URL, to output: URL, job: ShelfFileToolsJob) throws {
        let ext = normalizedExtension(output.pathExtension)
        let fileType: AVFileType = ext == "m4a" ? .m4a : videoFileType(for: ext)
        guard let session = AVAssetExportSession(asset: AVURLAsset(url: input),
                                                 presetName: AVAssetExportPresetPassthrough),
              session.supportedFileTypes.contains(fileType) else { throw ShelfFileToolsError.unsupported }
        session.outputURL = output
        session.outputFileType = fileType
        session.metadata = []
        session.metadataItemFilter = .forSharing()
        let done = DispatchSemaphore(value: 0)
        try job.running(stoppable: { session.cancelExport() }) {
            session.exportAsynchronously { done.signal() }
            done.wait()
        }
        try job.check()
        guard session.status == .completed else { throw ShelfFileToolsError.unsupported }
    }
}
