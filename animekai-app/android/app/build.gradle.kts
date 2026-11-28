plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.animekai.watchanime"
    compileSdk = 36
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.animekai.watchanime"
        minSdk = 24
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["ADMOB_APP_ID"] = ""
    }

    val admobAppId = providers.gradleProperty("ADMOB_APP_ID").orNull
        ?: System.getenv("ADMOB_APP_ID")
        ?: ""
    val releaseTaskRequested = gradle.startParameter.taskNames.any {
        it.contains("release", ignoreCase = true)
    }
    val productionAppIdPattern = Regex("^ca-app-pub-\\d{16}~\\d{10}$")
    val isGoogleTestAppId = admobAppId.contains("3940256099942544")
    if (releaseTaskRequested &&
        (!productionAppIdPattern.matches(admobAppId) || isGoogleTestAppId)
    ) {
        throw GradleException(
            "Release builds require a real package-specific ADMOB_APP_ID. " +
                "Pass -PADMOB_APP_ID=ca-app-pub-<16 digits>~<10 digits>."
        )
    }

    val keystorePath = System.getenv("ANDROID_KEYSTORE_PATH")

    signingConfigs {
        create("release") {
            if (keystorePath != null) {
                storeFile = file(keystorePath)
                storePassword = System.getenv("ANDROID_KEYSTORE_PASSWORD") ?: ""
                keyAlias = System.getenv("ANDROID_KEY_ALIAS") ?: "upload"
                keyPassword = System.getenv("ANDROID_KEY_PASSWORD") ?: ""
            }
        }
    }

    buildTypes {
        release {
            configure<com.google.firebase.crashlytics.buildtools.gradle.CrashlyticsExtension> {
                mappingFileUploadEnabled = false
            }
            manifestPlaceholders["ADMOB_APP_ID"] = admobAppId
            signingConfig = if (keystorePath != null) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
            isMinifyEnabled = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        debug {
            // Debug builds do not request test ads unless ADS_DEBUG_TEST_MODE is
            // explicitly enabled in the Flutter environment.
            manifestPlaceholders["ADMOB_APP_ID"] =
                "ca-app-pub-3940256099942544~3347511713"
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
