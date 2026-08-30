# Build without Android Studio

1. Install JDK 17.
2. Install Android SDK + Build Tools 35 and Platform 35.
3. Set ANDROID_HOME (or ANDROID_SDK_ROOT) to your SDK folder.
4. Install Gradle 8.10.2 once OR run `gradle wrapper --gradle-version 8.10.2`.
5. From this folder run:
   `gradlew.bat assembleDebug`
6. APK:
   `app\\build\\outputs\\apk\\debug\\app-debug.apk`

The included `build-apk.bat` automates the build after Gradle is available.

This project deliberately does not claim that the bundled Kotlin fallback is a
state-of-the-art neural model. Real GGUF/MNN model weights and native runtime
integration are separate from APK compilation.
