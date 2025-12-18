# Flutter & Dart
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.** { *; }
-dontwarn io.flutter.embedding.**

# Kotlin coroutines
-dontwarn kotlinx.coroutines.**
-keep class kotlinx.coroutines.** { *; }

# Firebase / Play Services
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**

# OkHttp/Okio (used by Firebase)
-dontwarn okhttp3.**
-dontwarn okio.**

# Gson (if used transitively)
-keep class com.google.gson.** { *; }
-dontwarn com.google.gson.**

# Keep models with default constructors (for Firestore deserialization)
-keepclassmembers class ** {
    @com.google.firebase.firestore.PropertyName <fields>;
}

# Keep annotations
-keepattributes *Annotation*
