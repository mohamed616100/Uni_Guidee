plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {

    namespace = "com.example.bloc_statemanagement"

    compileSdk = flutter.compileSdkVersion

    ndkVersion = flutter.ndkVersion

    compileOptions {

        sourceCompatibility =
            JavaVersion.VERSION_11

        targetCompatibility =
            JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget =
            JavaVersion.VERSION_11.toString()
    }

    defaultConfig {

        applicationId =
            "com.example.bloc_statemanagement"

        minSdk =
            flutter.minSdkVersion

        targetSdk =
            flutter.targetSdkVersion

        versionCode =
            flutter.versionCode

        versionName =
            flutter.versionName
    }

    buildTypes {

        release {

            signingConfig =
                signingConfigs.getByName(
                    "debug",
                )
        }
    }
}

configurations.all {

    resolutionStrategy {

        force(
            "androidx.browser:browser:1.8.0"
        )

        force(
            "androidx.core:core:1.15.0"
        )

        force(
            "androidx.core:core-ktx:1.15.0"
        )
    }
}

flutter {
    source = "../.."
}