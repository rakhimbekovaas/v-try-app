plugins {
    id("com.android.application")
    id("kotlin-android")
    // Flutter плагин
    id("dev.flutter.flutter-gradle-plugin")
    // Подключаем Google Services (Firebase) — он должен идти ПОСЛЕ flutter плагина
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.my_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // Убедись, что этот ID совпадает с тем, что ты ввела в консоли Firebase
        applicationId = "com.example.my_app"
        
        // Для Firebase Auth лучше ставить 23, чтобы точно не было проблем с библиотеками
        minSdk = 23 
        
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // Исправила на стандартный release конфиг, если ты еще не создавала свои ключи
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Импорт Firebase BoM
    implementation(platform("com.google.firebase:firebase-bom:33.1.0"))
    
    // Библиотека для регистрации и входа
    implementation("com.google.firebase:firebase-auth")
}