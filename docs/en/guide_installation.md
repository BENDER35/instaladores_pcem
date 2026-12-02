# Installation Guide: PCEM and 86box

## Introduction

This guide will explain how to install and configure PCEM and 86box on Windows and Linux systems. Both are x86 emulators that allow you to run old operating systems and software from that platform.

## PCEM

### What is PCEM?
PCEM is a PC emulator that emulates old computer hardware, from the classic IBM PC AT to Pentium II-based systems. It's ideal for running MS-DOS, Windows 95/98, and old software.

### Installation on Linux

1. Run the installation script:
   ```bash
   chmod +x scripts/install_pcem_linux.sh
   sudo ./scripts/install_pcem_linux.sh
   ```

2. The script will:
   - Update your system's repositories
   - Install necessary dependencies (SDL2, GTK, etc.)
   - Download PCEM source code
   - Compile and install the emulator

3. To run PCEM:
   ```bash
   pcem
   ```

### Installation on Windows

1. Run PowerShell as administrator:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_pcem.ps1
   ```

2. Or use the .NET application:
   - Run `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe`
   - Select option 1 to install PCEM

### Basic Configuration

When starting PCEM for the first time, you need to:
1. Select the machine type (AT, XT, etc.)
2. Load a BIOS or disk image
3. Configure the emulated RAM
4. Insert a boot disk (ISO or disk image)

## 86box

### What is 86box?
86box is a modern fork of PCem with improvements and support for more hardware. It's more accurate and supports a wider range of old hardware configurations.

### Installation on Linux

1. Run the installation script:
   ```bash
   chmod +x scripts/install_86box_linux.sh
   sudo ./scripts/install_86box_linux.sh
   ```

2. The script will:
   - Update your system's repositories
   - Install necessary dependencies
   - Download 86box source code
   - Compile and install the emulator

3. To run 86box:
   ```bash
   86box
   ```

### Installation on Windows

1. Run PowerShell as administrator:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_86box.ps1
   ```

2. Or use the .NET application:
   - Run `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe`
   - Select option 2 to install 86box

### Basic Configuration

When starting 86box for the first time:
1. Use the hardware manager to configure components
2. Load a boot disk image
3. Configure the CPU and memory
4. Select the guest operating system

## Additional Tips

- Both emulators work best with disk images (IMD, RAW, ISO)
- For optimal performance, assign sufficient RAM to the emulator
- Consult official documentation for specific compatible hardware
- Keep emulators updated for best results

## Support

If you encounter issues during installation:
1. Check that you meet system requirements
2. Ensure you have internet connection to download packages
3. Review error logs shown during installation
4. Visit official PCEM and 86box forums