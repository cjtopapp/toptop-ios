# =============================================================================
# R8 / ProGuard rules for cjtoph (release builds)
# Referenced from android/app/build.gradle.kts (buildTypes.release.proguardFiles).
# The Flutter Gradle plugin and each plugin AAR already ship consumer rules;
# the rules below only add what is needed on top of them.
# =============================================================================

# ---- Common attributes (reflection, generics, annotations) -------------------
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod,Exceptions
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# ---- Flutter embedding / JNI -------------------------------------------------
# Native (JNI) entry points must keep their names.
-keepclasseswithmembernames class * {
    native <methods>;
}
-keep class io.flutter.embedding.engine.FlutterJNI { *; }
-keep class io.flutter.plugin.platform.** { *; }
-keep class io.flutter.plugins.GeneratedPluginRegistrant { *; }
-keep @androidx.annotation.Keep class * { *; }
-keepclassmembers class * {
    @androidx.annotation.Keep *;
}
# Deferred components (Play Core split install) are not used by this app.
-dontwarn io.flutter.embedding.engine.deferredcomponents.**
-dontwarn io.flutter.embedding.android.FlutterPlayStoreSplitApplication

# ---- webview_flutter ---------------------------------------------------------
# JavaScript channels (e.g. 'FlutterClose') are exposed via @JavascriptInterface
# and are looked up reflectively by android.webkit.
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keep class io.flutter.plugins.webviewflutter.** { *; }
-dontwarn android.webkit.**

# ---- video_player (ExoPlayer / Media3) ---------------------------------------
-keep class io.flutter.plugins.videoplayer.** { *; }
# Media3 loads optional decoder/extension renderers reflectively by class name.
-keep class androidx.media3.decoder.** { *; }
-keepclassmembers class androidx.media3.exoplayer.** {
    <init>(...);
}
-dontwarn androidx.media3.**
-dontwarn com.google.android.exoplayer2.**

# ---- in_app_update (Google Play Core / Play Services) ------------------------
-keep class de.ffuf.in_app_update.** { *; }
-keep class com.google.android.play.core.** { *; }
-keep class com.google.android.gms.tasks.** { *; }
-dontwarn com.google.android.play.core.**
-dontwarn com.google.android.gms.**

# ---- Misc. warnings emitted by common transitive dependencies ----------------
-dontwarn javax.annotation.**
-dontwarn org.checkerframework.**
-dontwarn org.codehaus.mojo.animal_sniffer.**
-dontwarn com.google.errorprone.annotations.**
-dontwarn kotlin.Unit
