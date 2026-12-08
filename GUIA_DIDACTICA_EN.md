# Didactic guide — PCEM and 86box

## What you will learn

- What PCEM and 86box are and what they are used for.
- How to install the emulators on Linux and Windows.
- How to use the `PCEMManager` .NET application.
- How to launch the project from Android or Termux.

## 1. Basic concepts

PCEM and 86box emulate a complete x86 computer (CPU, graphics card, sound and
disks). They are used to run old operating systems and period software without
real hardware.

## 2. Linux installation

```bash
git clone https://github.com/BENDER35/instaladores_pcem.git
cd instaladores_pcem
chmod +x scripts/*.sh
./scripts/install_pcem_linux.sh
./scripts/install_86box_linux.sh
```

The scripts download dependencies and build the emulator. Follow the on-screen
instructions.

## 3. Windows installation

1. Open PowerShell as administrator.
2. Run `windows\install_pcem.ps1` or `windows\install_86box.ps1`.
3. To use the .NET interface, run the `PCEMManager` binary or download the
   self-contained build from the releases page.

## 4. Android and Termux

- The Android app (`android/`) lists the installers and can send the command to
  Termux.
- The Termux CLI (`termux/instaladores-pcem.sh`) detects the project programs and
  runs the one you choose.

## 5. Checks

- `dotnet --info` should show the installed SDK or runtime.
- If the emulator does not start, check that the graphics dependencies are
  installed and that you have administrator privileges.

## 6. Best practices

- Do not run third-party scripts without reviewing them.
- Download ROMs and operating systems only from legal sources.
- Keep a backup of your disk images.
