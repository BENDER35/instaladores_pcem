# Android (GUI + Termux)

Aplicación Android de **PCEM y 86box**. La interfaz es una WebView local y los
instaladores se ejecutan en **Termux** mediante `com.termux.RUN_COMMAND`.

- Paquete: `com.bender35.instaladorespcem`
- SDK mínimo: 24 (Android 7)
- Compilar: `bash android/build.sh` (Android SDK build-tools 35.0.0 + JDK 17/21)
- CLI Termux: `bash termux/instaladores-pcem.sh`

El APK queda en `android/instaladores-pcem.apk`.
