allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

buildscript {
    repositories {
        google()
        mavenCentral()
        // لو محتاج مستودعات إضافية ضيقها هنا
    }
    dependencies {
    // Android Gradle Plugin
    classpath("com.android.tools.build:gradle:8.6.0")

    //Kotlin Gradle Plugin (متوافق مع AGP 8.6)
    classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:1.9.24")

    // فعل السطر اللي تحت وعدل النسخة حسب حاجتك Firebase/Play Services لو بتستعمل 
    // classpath("com.google.gms:google-services:4.4.2")

    // Crashlytics لو بتستخدم
    // classpath("com.google.firebase:firebase-crashlytics-gradle:3.0.2")
    }
}
