# Flutter WebRTC ProGuard Rules

# Keep WebRTC classes
-keep class org.webrtc.** { *; }
-dontwarn org.webrtc.**

# Keep DeepAR classes (optional dependency)
-dontwarn ai.deepar.ar.**
-keep class ai.deepar.ar.** { *; }

# Keep Flutter WebRTC plugin classes
-keep class com.cloudwebrtc.webrtc.** { *; }
-dontwarn com.cloudwebrtc.webrtc.**

# Keep video classes
-keep class com.cloudwebrtc.webrtc.video.** { *; }

# General Android rules
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception

# Keep native methods
-keepclasseswithmembernames class * {
    native <methods>;
}
