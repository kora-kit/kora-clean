package dev.brick.brick_clean

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, ReviewWidgetStore.CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "publish") {
                    ReviewWidgetStore.publish(applicationContext, call.arguments as? Map<*, *>)
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }
}
