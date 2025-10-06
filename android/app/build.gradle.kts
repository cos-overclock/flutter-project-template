import java.util.Base64

val dartDefines: Map<String, String> by lazy {
    // カンマ区切りかつ Base64 でエンコードされている dart-defines をデコードして変数に格納します。
    providers.gradleProperty("dart-defines").orNull
        ?.split(',')
        ?.mapNotNull { entry ->
            // 1つずつ Base64 デコード → "KEY=VALUE" を分割
            runCatching {
                val decoded = String(Base64.getDecoder().decode(entry), Charsets.UTF_8)
                val parts = decoded.split('=', limit = 2)
                if (parts.size == 2) parts[0] to parts[1] else null
            }.getOrNull()
        }
        ?.toMap()
        ?: emptyMap()
}


plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.flutter_project_template"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = dartDefines["appId"] ?: "com.example.flutter_project_template"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    flavorDimensions += "default"
    productFlavors {
        create("production") {
            dimension = "default"
            applicationIdSuffix = ".production"
            resValue(
                type = "string",
                name = "app_name",
                value = dartDefines["appName"] ?: "MyApp")
        }
        create("development") {
            dimension = "default"
            applicationIdSuffix = ".development"
            resValue(
                type = "string",
                name = "app_name",
                value = dartDefines["appName"] ?: "MyApp dev")
        }
    }
}

flutter {
    source = "../.."
}
