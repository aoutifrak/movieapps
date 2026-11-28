plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.nineanime.animeonlinewatch"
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
        applicationId = "com.nineanime.animeonlinewatch"
        minSdk = 24
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["ADMOB_APP_ID"] = ""
    }

    val adsEnabledRaw = providers.gradleProperty("ADS_ENABLED").orNull
        ?: System.getenv("ADS_ENABLED")
        ?: "false"
    val adsEnabled = when (adsEnabledRaw.trim().lowercase()) {
        "true" -> true
        "false" -> false
        else -> throw GradleException("ADS_ENABLED must be true or false.")
    }
    val admobAppId = providers.gradleProperty("ADMOB_APP_ID").orNull
        ?: System.getenv("ADMOB_APP_ID")
        ?: ""
    val productionAppIdPattern = Regex("^ca-app-pub-\\d{16}~\\d{10}$")
    val isGoogleTestAppId = admobAppId.contains("3940256099942544")
    val hasValidProductionAppId =
        productionAppIdPattern.matches(admobAppId) && !isGoogleTestAppId
    if (admobAppId.isNotBlank() && !hasValidProductionAppId) {
        throw GradleException(
            "ADMOB_APP_ID must be a valid production app ID when supplied; " +
                "Google test IDs are not accepted."
        )
    }
    if (adsEnabled && !hasValidProductionAppId) {
        throw GradleException(
            "ADS_ENABLED=true requires a valid production ADMOB_APP_ID."
        )
    }

    val releaseTaskRequested = gradle.startParameter.taskNames.any { taskName ->
        val task = taskName.substringAfterLast(':').lowercase()
        task.contains("release") || task.contains("bundlerelease") || task.contains("assemblerelease")
    }
    val keystorePath = System.getenv("ANDROID_KEYSTORE_PATH")?.trim()
    val keystorePassword = System.getenv("ANDROID_KEYSTORE_PASSWORD")
    val releaseKeyAlias = System.getenv("ANDROID_KEY_ALIAS")
    val releaseKeyPassword = System.getenv("ANDROID_KEY_PASSWORD")
    val signingValues = linkedMapOf(
        "ANDROID_KEYSTORE_PATH" to keystorePath,
        "ANDROID_KEYSTORE_PASSWORD" to keystorePassword,
        "ANDROID_KEY_ALIAS" to releaseKeyAlias,
        "ANDROID_KEY_PASSWORD" to releaseKeyPassword,
    )
    val missingSigningValues = signingValues.filterValues { it.isNullOrBlank() }.keys
    if (releaseTaskRequested) {
        if (missingSigningValues.isNotEmpty()) {
            throw GradleException(
                "Release signing requires non-blank ${missingSigningValues.joinToString(", ")}. " +
                    "Set all four Android signing environment variables before a release/bundle task."
            )
        }
        val keystoreFile = file(keystorePath!!)
        if (!keystoreFile.isFile) {
            throw GradleException(
                "Release signing keystore file was not found: ${keystoreFile.absolutePath}"
            )
        }
    }

    signingConfigs {
        create("release") {
            if (releaseTaskRequested) {
                storeFile = file(keystorePath!!)
                storePassword = keystorePassword!!
                keyAlias = releaseKeyAlias!!
                keyPassword = releaseKeyPassword!!
            }
        }
    }

    buildTypes {
        release {
            // Keep the release manifest free of an AdMob app ID while the
            // remotely controlled ads config is disabled. The Flutter ad
            // service also refuses to initialize or request ads in that state.
            manifestPlaceholders["ADMOB_APP_ID"] = if (adsEnabled) admobAppId else ""
            if (releaseTaskRequested) {
                signingConfig = signingConfigs.getByName("release")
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
