package dev.brick.brick_clean_media

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.StatFs
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors

class BrickCleanMediaPlugin : FlutterPlugin, MethodChannel.MethodCallHandler, EventChannel.StreamHandler {
    private lateinit var context: Context
    private lateinit var channel: MethodChannel
    private lateinit var events: EventChannel
    private val main = Handler(Looper.getMainLooper())
    private val worker: ExecutorService = Executors.newSingleThreadExecutor()
    private var sink: EventChannel.EventSink? = null
    private var compressor: VideoCompressor? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "dev.brick.brick_clean_media")
        channel.setMethodCallHandler(this)
        events = EventChannel(binding.binaryMessenger, "dev.brick.brick_clean_media/progress")
        events.setStreamHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        events.setStreamHandler(null)
        compressor?.cancel()
        worker.shutdown()
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        sink = events
    }

    override fun onCancel(arguments: Any?) {
        sink = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "videoFrame" -> videoFrame(call, result)
            "freeSpace" -> result.success(StatFs(context.filesDir.path).availableBytes)
            "compressVideo" -> compress(call, result)
            "pairedStill" -> result.error("not_supported", null, null)
            "cancelConversion" -> {
                compressor?.cancel()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun videoFrame(call: MethodCall, result: MethodChannel.Result) {
        val id = call.argument<String>("id")
        val percent = call.argument<Int>("percent")
        val maxSide = call.argument<Int>("maxSide")
        if (id == null || percent == null || maxSide == null) {
            result.error("invalid", null, null)
            return
        }
        worker.execute {
            val frame = VideoFrames.read(context, id, percent, maxSide)
            main.post {
                if (frame == null) result.error("unreadable", null, null) else result.success(frame)
            }
        }
    }

    private fun compress(call: MethodCall, result: MethodChannel.Result) {
        val id = call.argument<String>("id")
        val bitrate = call.argument<Int>("bitrate")
        val shortSide = call.argument<Int>("shortSide")
        if (id == null || bitrate == null || shortSide == null) {
            result.error("invalid", null, null)
            return
        }
        if (compressor != null) {
            result.error("busy", null, null)
            return
        }
        val started = VideoCompressor(context, main, worker, { progress -> sink?.success(progress) }) { outcome ->
            compressor = null
            when (outcome) {
                is VideoCompressor.Outcome.Written -> result.success(mapOf("id" to outcome.id, "size" to outcome.size))
                VideoCompressor.Outcome.Cancelled -> result.error("cancelled", null, null)
                VideoCompressor.Outcome.Unreadable -> result.error("unreadable", null, null)
                VideoCompressor.Outcome.Failed -> result.error("failed", null, null)
            }
        }
        compressor = started
        started.start(id, bitrate, shortSide)
    }
}
