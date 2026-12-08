# Guía didáutica — PCEM y 86box

## Qué vas a deprender

- Qué son PCEM y 86box y pa qué sirven.
- Cómo instalar los emuladores en Linux y Windows.
- Cómo usar l'aplicación .NET `PCEMManager`.
- Cómo llanzar el proyeutu dende Android o Termux.

## 1. Conceutos básicos

PCEM y 86box emulen un ordenador x86 completu (CPU, tarxeta gráfica, soníu y
discos). Sirven pa executar sistemes operativos antiguos y software de dómina
ensin hardware real.

## 2. Instalación en Linux

```bash
git clone https://github.com/BENDER35/instaladores_pcem.git
cd instaladores_pcem
chmod +x scripts/*.sh
./scripts/install_pcem_linux.sh
./scripts/install_86box_linux.sh
```

Los scripts descarguen les dependencies y compilen el emulador. Sigue les
instrucciones que salen na pantalla.

## 3. Instalación en Windows

1. Abre PowerShell como alministrador.
2. Executa `windows\install_pcem.ps1` o `windows\install_86box.ps1`.
3. Pa usar la interfaz .NET, executa'l binariu de `PCEMManager` o descarga la
   versión autocontenida de la páxina de releases.

## 4. Android y Termux

- L'app Android (`android/`) amuesa los instaladores y permite unviar la orde a
  Termux.
- El CLI de Termux (`termux/instaladores-pcem.sh`) detecta los programes del
  proyeutu y executa'l que elixas.

## 5. Comprobaciones

- `dotnet --info` tien d'amosar el SDK o runtime instaláu.
- Si l'emulador nun arranca, revisa que les dependencies gráfiques tean
  instalaes y que tengas permisos d'alministrador.

## 6. Bones práctiques

- Nun escutes scripts de terceros ensin revisalos.
- Descarga les ROMs y sistemes operativos solo de fontes llegales.
- Caltién una copia de seguridá de les tos imáxenes de discu.
