# Android App Detection Strategy

## Overview

To intercept when users open addictive apps, we need native Android code that monitors foreground app changes and communicates with Flutter.

## Implementation Approaches

### Method 1: AccessibilityService (RECOMMENDED)

**Pros:**
- Real-time detection
- Works on modern Android versions
- Can detect app switches instantly

**Cons:**
- Requires accessibility permission (users might be hesitant)
- Can be disabled by user
- Needs careful explanation in UI

**Implementation:**

```kotlin
// android/app/src/main/kotlin/com/example/dopamine_war/AppDetectionService.kt

package com.example.dopamine_war

import android.accessibilityservice.AccessibilityService
import android.view.accessibility.AccessibilityEvent
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class AppDetectionService : AccessibilityService() {
    private var methodChannel: MethodChannel? = null

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event?.eventType == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
            val packageName = event.packageName?.toString() ?: return

            // Check if this is a target app
            if (isTargetApp(packageName)) {
                triggerInterception(packageName)
            }
        }
    }

    private fun isTargetApp(packageName: String): Boolean {
        val targetApps = listOf(
            "com.instagram.android",
            "com.zhiliaoapp.musically", // TikTok
            "com.twitter.android",
            "com.facebook.katana"
        )
        return targetApps.contains(packageName)
    }

    private fun triggerInterception(packageName: String) {
        // Send to Flutter via MethodChannel
        methodChannel?.invokeMethod("appDetected", packageName)
    }

    override fun onInterrupt() {
        // Handle interruption
    }
}
```

**AndroidManifest.xml:**

```xml
<service
    android:name=".AppDetectionService"
    android:permission="android.permission.BIND_ACCESSIBILITY_SERVICE"
    android:exported="false">
    <intent-filter>
        <action android:name="android.accessibilityservice.AccessibilityService" />
    </intent-filter>
    <meta-data
        android:name="android.accessibilityservice"
        android:resource="@xml/accessibility_service_config" />
</service>
```

**res/xml/accessibility_service_config.xml:**

```xml
<?xml version="1.0" encoding="utf-8"?>
<accessibility-service
    xmlns:android="http://schemas.android.com/apk/res/android"
    android:accessibilityEventTypes="typeWindowStateChanged"
    android:accessibilityFeedbackType="feedbackGeneric"
    android:accessibilityFlags="flagDefault"
    android:canRetrieveWindowContent="false"
    android:description="@string/accessibility_service_description"
    android:notificationTimeout="100" />
```

---

### Method 2: UsageStatsManager (Polling)

**Pros:**
- Doesn't require accessibility permission
- More acceptable to users

**Cons:**
- Requires "Usage Access" permission
- Polling-based (less real-time)
- Higher battery consumption

**Implementation:**

```kotlin
// android/app/src/main/kotlin/com/example/dopamine_war/AppUsageMonitor.kt

package com.example.dopamine_war

import android.app.usage.UsageStatsManager
import android.content.Context
import android.os.Handler
import android.os.Looper

class AppUsageMonitor(private val context: Context) {
    private val handler = Handler(Looper.getMainLooper())
    private var lastDetectedApp: String? = null

    fun startMonitoring(onAppDetected: (String) -> Unit) {
        val runnable = object : Runnable {
            override fun run() {
                val foregroundApp = getForegroundApp()
                if (foregroundApp != null && foregroundApp != lastDetectedApp) {
                    if (isTargetApp(foregroundApp)) {
                        onAppDetected(foregroundApp)
                    }
                    lastDetectedApp = foregroundApp
                }
                handler.postDelayed(this, 500) // Check every 500ms
            }
        }
        handler.post(runnable)
    }

    private fun getForegroundApp(): String? {
        val usageStatsManager = context.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
        val time = System.currentTimeMillis()

        val usageEvents = usageStatsManager.queryEvents(time - 1000, time)
        var lastEvent: String? = null

        while (usageEvents.hasNextEvent()) {
            val event = android.app.usage.UsageEvents.Event()
            usageEvents.getNextEvent(event)
            if (event.eventType == android.app.usage.UsageEvents.Event.ACTIVITY_RESUMED) {
                lastEvent = event.packageName
            }
        }

        return lastEvent
    }

    private fun isTargetApp(packageName: String): Boolean {
        // Same logic as Method 1
        return listOf(
            "com.instagram.android",
            "com.zhiliaoapp.musically",
            "com.twitter.android"
        ).contains(packageName)
    }
}
```

---

## Flutter Integration via Platform Channels

**main.dart (add to initialization):**

```dart
import 'package:flutter/services.dart';

class AppDetectionChannel {
  static const platform = MethodChannel('com.dopaminewar/app_detection');

  static void init() {
    platform.setMethodCallHandler((call) async {
      if (call.method == 'appDetected') {
        final String packageName = call.arguments;
        // Navigate to InterceptionScreen
        navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder: (context) => InterceptionScreen(
              appPackageName: packageName,
            ),
          ),
        );
      }
    });
  }
}
```

**MainActivity.kt:**

```kotlin
package com.example.dopamine_war

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.dopaminewar/app_detection"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            when (call.method) {
                "startMonitoring" -> {
                    startAppDetectionService()
                    result.success(true)
                }
                "stopMonitoring" -> {
                    stopAppDetectionService()
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun startAppDetectionService() {
        val intent = Intent(this, AppDetectionService::class.java)
        startService(intent)
    }

    private fun stopAppDetectionService() {
        val intent = Intent(this, AppDetectionService::class.java)
        stopService(intent)
    }
}
```

---

## Permissions Required

**AndroidManifest.xml:**

```xml
<uses-permission android:name="android.permission.PACKAGE_USAGE_STATS" />
<uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
<uses-permission android:name="android.permission.BIND_ACCESSIBILITY_SERVICE"
    tools:ignore="ProtectedPermissions" />
```

---

## User Permission Flow

1. **First Launch:**
   - Show explanation screen
   - Explain why accessibility/usage permission is needed
   - Direct user to Settings

2. **Permission Check:**
```dart
Future<bool> checkAccessibilityPermission() async {
  return await platform.invokeMethod('isAccessibilityEnabled');
}
```

3. **Request Permission:**
```dart
Future<void> requestAccessibilityPermission() async {
  await platform.invokeMethod('openAccessibilitySettings');
}
```

---

## Recommended Approach for V1

**Use AccessibilityService** because:
- More reliable for real-time detection
- Better user experience (instant interception)
- Can be properly explained as "Focus Protection"

**Next Steps:**
1. Create `AppDetectionService.kt`
2. Set up MethodChannel communication
3. Add permission request UI
4. Test with Instagram, TikTok, etc.
5. Add foreground service for background monitoring

---

## Security & Privacy

- **No data collection:** Only detect app launches locally
- **No internet:** All data stays on device
- **Transparency:** Clear explanation in UI
- **User control:** Can disable service anytime

This is a **legitimate use case** for accessibility services - helping users build self-control.
