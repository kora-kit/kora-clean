import AVFoundation
import Flutter
import Photos
import UIKit

public final class BrickCleanMediaPlugin: NSObject, FlutterPlugin, FlutterStreamHandler {
    private var sink: FlutterEventSink?
    private var conversion: Conversion?

    public static func register(with registrar: FlutterPluginRegistrar) {
        let instance = BrickCleanMediaPlugin()
        let channel = FlutterMethodChannel(name: "dev.brick.brick_clean_media", binaryMessenger: registrar.messenger())
        registrar.addMethodCallDelegate(instance, channel: channel)
        let events = FlutterEventChannel(name: "dev.brick.brick_clean_media/progress", binaryMessenger: registrar.messenger())
        events.setStreamHandler(instance)
    }

    public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        sink = events
        return nil
    }

    public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        sink = nil
        return nil
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "videoFrame":
            guard let id = args["id"] as? String, let percent = args["percent"] as? Int,
                  let maxSide = args["maxSide"] as? Int else {
                result(FlutterError(code: "invalid", message: nil, details: nil))
                return
            }
            VideoFrames.read(id: id, percent: percent, maxSide: maxSide) { data in
                DispatchQueue.main.async {
                    if let data { result(FlutterStandardTypedData(bytes: data)) } else {
                        result(FlutterError(code: "unreadable", message: nil, details: nil))
                    }
                }
            }
        case "burstFrames":
            guard let id = args["id"] as? String, let frames = BurstFrames.read(id: id) else {
                result(FlutterError(code: "unreadable", message: nil, details: nil))
                return
            }
            result(frames)
        case "freeSpace":
            let url = URL(fileURLWithPath: NSHomeDirectory())
            let values = try? url.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey])
            result(values?.volumeAvailableCapacityForImportantUsage.map { Int($0) })
        case "compressVideo", "pairedStill":
            guard let id = args["id"] as? String else {
                result(FlutterError(code: "invalid", message: nil, details: nil))
                return
            }
            guard conversion == nil else {
                result(FlutterError(code: "busy", message: nil, details: nil))
                return
            }
            let started = Conversion(progress: { [weak self] value in
                DispatchQueue.main.async { self?.sink?(value) }
            }, done: { [weak self] outcome in
                DispatchQueue.main.async {
                    self?.conversion = nil
                    switch outcome {
                    case let .written(newId, size): result(["id": newId, "size": size])
                    case let .refused(code): result(FlutterError(code: code, message: nil, details: nil))
                    }
                }
            })
            conversion = started
            if call.method == "compressVideo" {
                started.compress(id: id, shortSide: args["shortSide"] as? Int ?? 1080)
            } else {
                started.keepStill(id: id)
            }
        case "cancelConversion":
            conversion?.cancel()
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
