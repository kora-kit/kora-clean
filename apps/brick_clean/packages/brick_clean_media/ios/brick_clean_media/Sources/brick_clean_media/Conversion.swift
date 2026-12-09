import AVFoundation
import Photos

final class Conversion {
    enum Outcome {
        case written(String, Int)
        case refused(String)
    }

    private let progress: (Double) -> Void
    private let done: (Outcome) -> Void
    private var export: AVAssetExportSession?
    private var timer: DispatchSourceTimer?
    private var cancelled = false
    private var finished = false

    init(progress: @escaping (Double) -> Void, done: @escaping (Outcome) -> Void) {
        self.progress = progress
        self.done = done
    }

    func cancel() {
        cancelled = true
        export?.cancelExport()
    }

    func compress(id: String, shortSide: Int) {
        guard let original = Self.asset(id), original.mediaType == .video else {
            finish(.refused("unreadable"))
            return
        }
        let options = PHVideoRequestOptions()
        options.isNetworkAccessAllowed = false
        options.deliveryMode = .highQualityFormat
        PHImageManager.default().requestAVAsset(forVideo: original, options: options) { video, _, _ in
            guard let video,
                  let session = AVAssetExportSession(asset: video, presetName: Self.preset(shortSide)) else {
                self.finish(.refused("unreadable"))
                return
            }
            let url = Self.temporary("mp4")
            session.outputURL = url
            session.outputFileType = .mp4
            session.shouldOptimizeForNetworkUse = false
            self.export = session
            self.watch(session)
            session.exportAsynchronously {
                self.timer?.cancel()
                guard session.status == .completed, !self.cancelled else {
                    try? FileManager.default.removeItem(at: url)
                    self.finish(.refused(self.cancelled ? "cancelled" : "failed"))
                    return
                }
                self.publish(url, type: .video, original: original)
            }
        }
    }

    func keepStill(id: String) {
        guard let original = Self.asset(id), original.mediaSubtypes.contains(.photoLive),
              let still = PHAssetResource.assetResources(for: original).first(where: { $0.type == .photo }) else {
            finish(.refused("not_convertible"))
            return
        }
        let url = Self.temporary("heic")
        let options = PHAssetResourceRequestOptions()
        options.isNetworkAccessAllowed = false
        PHAssetResourceManager.default().writeData(for: still, toFile: url, options: options) { error in
            guard error == nil, !self.cancelled else {
                try? FileManager.default.removeItem(at: url)
                self.finish(.refused(error == nil ? "cancelled" : "unreadable"))
                return
            }
            self.publish(url, type: .photo, original: original)
        }
    }

    private func publish(_ url: URL, type: PHAssetResourceType, original: PHAsset) {
        let size = (try? FileManager.default.attributesOfItem(atPath: url.path)[.size] as? Int) ?? nil
        var placeholder: PHObjectPlaceholder?
        PHPhotoLibrary.shared().performChanges({
            let request = PHAssetCreationRequest.forAsset()
            let options = PHAssetResourceCreationOptions()
            options.shouldMoveFile = true
            request.addResource(with: type, fileURL: url, options: options)
            request.creationDate = original.creationDate
            placeholder = request.placeholderForCreatedAsset
        }) { saved, _ in
            try? FileManager.default.removeItem(at: url)
            guard saved, let id = placeholder?.localIdentifier, let size else {
                self.finish(.refused("failed"))
                return
            }
            self.finish(.written(id, size))
        }
    }

    private func watch(_ session: AVAssetExportSession) {
        let timer = DispatchSource.makeTimerSource(queue: .main)
        timer.schedule(deadline: .now(), repeating: .milliseconds(500))
        timer.setEventHandler { [weak self] in self?.progress(Double(session.progress)) }
        timer.resume()
        self.timer = timer
    }

    private func finish(_ outcome: Outcome) {
        guard !finished else { return }
        finished = true
        done(outcome)
    }

    private static func asset(_ id: String) -> PHAsset? {
        PHAsset.fetchAssets(withLocalIdentifiers: [id], options: nil).firstObject
    }

    private static func preset(_ shortSide: Int) -> String {
        shortSide <= 720 ? AVAssetExportPreset1280x720 : AVAssetExportPresetHEVC1920x1080
    }

    private static func temporary(_ ext: String) -> URL {
        FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension(ext)
    }
}
