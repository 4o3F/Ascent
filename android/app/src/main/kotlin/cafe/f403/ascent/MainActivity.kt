package cafe.f403.ascent

import androidx.annotation.NonNull
import android.content.Context
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "cafe.f403.ascent/main"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getDeveloperOptionState" -> result.success(getDeveloperOptionState(this))
                "getDeveloperOptionEnabled" -> result.success(isDevMode(this))
                else -> result.notImplemented()
            }
        }
    }

    // DEVELOPMENT_SETTINGS_ENABLED lives in Settings.Global since API 17; newer Android
    // no longer redirects Settings.Secure lookups of moved keys, so read Global directly.
    // Starting with Android 17 (API 37), the platform redacts development_settings_enabled
    // to 0 for third-party apps, so a 0 read there means "unknown" rather than "disabled".
    fun getDeveloperOptionState(context: Context): String {
        val rawOn = runCatching {
            Settings.Global.getInt(
                context.contentResolver,
                Settings.Global.DEVELOPMENT_SETTINGS_ENABLED, 0
            ) != 0
        }.getOrNull() ?: return "unknown"

        return when {
            rawOn -> "enabled"
            Build.VERSION.SDK_INT >= 37 -> "unknown"
            else -> "disabled"
        }
    }

    fun isDevMode(context: Context): Boolean {
        return getDeveloperOptionState(context) != "disabled"
    }
}
