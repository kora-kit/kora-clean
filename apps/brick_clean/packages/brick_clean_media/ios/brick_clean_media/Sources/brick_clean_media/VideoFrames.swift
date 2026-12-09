import AVFoundation
import Photos
import UIKit

enum VideoFrames {
    static func read(id: String, percent: Int, maxSide: Int, done: @escaping (Data?) -> Void) {
        guard let asset = PHAsset.fetchAssets(withLocalIdentifiers: [id], options: nil).firstObject,
              asset.mediaType == .video else {
            done(nil)
            return
        }
        let options = PHVideoRequestOptions()
        options.isNetworkAccessAllowed = false
        options.deliveryMode = .highQualityFormat
        PHImageManager.default().requestAVAsset(forVideo: asset, options: options) { video, _, _ in
            guard let video else {
                done(nil)
                return
            }
            DispatchQueue.global(qos: .userInitiated).async {
                let generator = AVAssetImageGenerator(asset: video)
                generator.appliesPreferredTrackTransform = true
                generator.maximumSize = CGSize(width: maxSide, height: maxSide)
                let seconds = asset.duration * Double(min(max(percent, 0), 100)) / 100
                let time = CMTime(seconds: seconds, preferredTimescale: 600)
                guard let image = try? generator.copyCGImage(at: time, actualTime: nil) else {
                    done(nil)
                    return
                }
                done(UIImage(cgImage: image).pngData())
            }
        }
    }
}
