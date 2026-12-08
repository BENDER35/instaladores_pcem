# Guía didáctica — PCEM y 86box

## Qué vas a aprender

- Qué son PCEM y 86box y para qué sirven.
- Cómo instalar los emuladores en Linux y Windows.
- Cómo usar la aplicación .NET `PCEMManager`.
- Cómo lanzar el proyecto desde Android o Termux.

## 1. Conceptos básicos

PCEM y 86box emulan un ordenador x86 completo (CPU, tarjeta gráfica, sonido y
discos). Sirven para ejecutar sistemas operativos antiguos y software de época
sin hardware real.

## 2. Instalación en Linux

```bash
git clone https://github.com/BENDER35/instaladores_pcem.git
cd instaladores_pcem
chmod +x scripts/*.sh
./scripts/install_pcem_linux.sh
./scripts/install_86box_linux.sh
```

Los scripts descargan las dependencias y compilan el emulador. Sigue las
instrucciones que aparecen en pantalla.

## 3. Instalación en Windows

1. Abre PowerShell como administrador.
2. Ejecuta `windows\install_pcem.ps1` o `windows\install_86box.ps1`.
3. Para usar la interfaz .NET, ejecuta el binario de `PCEMManager` o descarga la
   versión autocontenida de la página de releases.

## 4. Android y Termux

- La app Android (`android/`) muestra los instaladores y permite enviar la orden
  a Termux.
- El CLI de Termux (`termux/instaladores-pcem.sh`) detecta los programas del
  proyecto y ejecuta el que elijas.

## 5. Comprobaciones

- `dotnet --info` debe mostrar el SDK o runtime instalado.
- Si el emulador no arranca, revisa que las dependencias gráficas estén
  instaladas y que tengas permisos de administrador.

## 6. Buenas prácticas

- No ejecutes scripts de terceros sin revisarlos.
- Descarga las ROMs y sistemas operativos solo de fuentes legales.
- Mantén una copia de seguridad de tus imágenes de disco.
