package dev.verdor.verdor_mobile

import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

/**
 * 幽篁移动端 Android 宿主 Activity（生命周期安全绑定原生插件、深链回跳、扫码与零权限媒体/文档采集结果分发）。
 */
class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        VerdorNativePlugin.attachActivity(this)
        VerdorNativePlugin.handleIncomingIntent(intent)
    }

    override fun onResume() {
        super.onResume()
        VerdorNativePlugin.attachActivity(this)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        VerdorNativePlugin.handleIncomingIntent(intent)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        VerdorNativePlugin.attachActivity(this)
        if (VerdorNativePlugin.handleActivityResult(requestCode, resultCode, data)) {
            return
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onDestroy() {
        VerdorNativePlugin.detachActivity(this)
        super.onDestroy()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        VerdorNativePlugin.register(this, flutterEngine)
        VerdorNativePlugin.handleIncomingIntent(intent)
    }
}
