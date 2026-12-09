import Photos

enum BurstFrames {
    static func read(id: String) -> [[String: Any]]? {
        guard let asset = PHAsset.fetchAssets(withLocalIdentifiers: [id], options: nil).firstObject,
              let key = asset.burstIdentifier else {
            return nil
        }
        let options = PHFetchOptions()
        options.includeAllBurstAssets = true
        let frames = PHAsset.fetchAssets(withBurstIdentifier: key, options: options)
        var list: [[String: Any]] = []
        frames.enumerateObjects { frame, _, _ in
            list.append([
                "id": frame.localIdentifier,
                "picked": frame.burstSelectionTypes.contains(.userPick),
                "capturedAtMs": Int((frame.creationDate?.timeIntervalSince1970 ?? 0) * 1000),
                "width": frame.pixelWidth,
                "height": frame.pixelHeight,
            ])
        }
        return list
    }
}
