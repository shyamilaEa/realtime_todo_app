plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

apply(plugin = "com.google.gms.google-services")


android {
    namespace = "com.example.to_do_app"
    compileSdk = 35         // Corrected

    ndkVersion = "27.0.12077973"  // Correct

    defaultConfig {
        applicationId = "com.example.to_do_app"
        minSdk = 23             // Corrected for Kotlin DSL
        targetSdk = 35          // Corrected
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
