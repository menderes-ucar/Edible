import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.android.libraries.mapsplatform.secrets-gradle-plugin")
}

val mapsProperties = Properties()
val mapsPropertiesFiles = listOf(
    rootProject.file("secrets.properties"),
    rootProject.file("local.properties"),
)
for (propertiesFile in mapsPropertiesFiles) {
    if (propertiesFile.isFile) {
        propertiesFile.inputStream().use { input -> mapsProperties.load(input) }
        if (!mapsProperties.getProperty("MAPS_API_KEY").isNullOrBlank()) break
    }
}
val mapsApiKey = mapsProperties.getProperty("MAPS_API_KEY")?.trim().orEmpty()

if (mapsApiKey.isBlank()) {
    logger.warn("MAPS_API_KEY is missing. Add MAPS_API_KEY=... to android/local.properties or android/secrets.properties.")
}

// RELEASE KEYSTORE
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")

if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { input ->
        keystoreProperties.load(input)
    }
}

android {
    namespace = "com.mndrs.edible"
    compileSdk = 36
    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.mndrs.edible"
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["MAPS_API_KEY"] = mapsApiKey
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    // Release signing is only configured when key.properties is complete, so a
    // missing key file no longer breaks Gradle configuration (debug builds,
    // CI, fresh clones). Release builds without it fall back to debug signing
    // locally and are rejected by Google Play, which is the safe failure mode.
    val hasReleaseSigning =
        keystorePropertiesFile.exists() &&
            listOf("keyAlias", "keyPassword", "storeFile", "storePassword")
                .all { !keystoreProperties.getProperty(it).isNullOrBlank() }

    signingConfigs {
        if (hasReleaseSigning) {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig =
                if (hasReleaseSigning) signingConfigs.getByName("release")
                else signingConfigs.getByName("debug")
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:1.2.2")
}

flutter {
    source = "../.."
}