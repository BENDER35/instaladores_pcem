# PCEM and 86box Installer Scripts

Scripts and tools to install PCEM and 86box on Windows and Linux.

## Description

This project contains installation scripts and a .NET application that make it
easy to install and build PCEM and 86box, two popular x86 hardware emulators.

## Project layout

```
instaladores_pcem/
├── scripts/              # Bash installation scripts for Linux
│   ├── install_pcem_linux.sh
│   └── install_86box_linux.sh
├── windows/              # Windows tools
│   ├── install_pcem.ps1     # PowerShell script for PCEM
│   ├── install_86box.ps1    # PowerShell script for 86box
│   └── PCEMManager/         # .NET application for Windows
│       ├── PCEMManager.csproj
│       └── Program.cs
├── termux/               # Termux command-line launcher
├── android/              # Android GUI (WebView + Termux bridge)
└── docs/                 # Documentation in several languages
    ├── es/               # Spanish
    ├── en/               # English
    └── ast/              # Asturian (Bable)
```

## Requirements

### Linux
- Ubuntu/Debian or a derived distribution
- Internet connection
- Administrator privileges (sudo)

### Windows
- Windows 10/11
- .NET 8 Runtime (to run PCEMManager), or the self-contained build from the
  release page (no runtime needed)

## Installation

### Linux
```bash
git clone https://github.com/BENDER35/instaladores_pcem.git
cd instaladores_pcem

chmod +x scripts/*.sh

./scripts/install_pcem_linux.sh
./scripts/install_86box_linux.sh
```

### Windows
1. Open PowerShell as administrator.
2. Run `.\windows\install_pcem.ps1` or `.\windows\install_86box.ps1`.
3. Alternatively, download the self-contained `PCEMManager` build from the
   releases page and run `PCEMManager.exe`.

## Android and Termux
- **Android GUI**: `android/` contains a native WebView app that lists the
  available installers and can hand commands over to Termux.
- **Termux CLI**: `termux/instaladores-pcem.sh` detects the project programs and
  runs the one you choose.

Build the APK with `bash android/build.sh` (Android SDK build-tools 35.0.0 and
JDK 17/21 required).

## License

MIT
