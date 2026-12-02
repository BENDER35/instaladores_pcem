# Guía Didáctica de Instalación: PCEM y 86box

## Introducción

Esta guía le explicará cómo instalar y configurar PCEM y 86box en sus sistemas Windows y Linux. Ambos son emuladores de hardware x86 que le permiten ejecutar sistemas operativos antiguos y software de esa plataforma.

## PCEM

### ¿Qué es PCEM?
PCEM es un emulador de PC que emula hardware de computadoras antiguas, desde la clásica IBM PC AT hasta sistemas basados en Pentium II. Es ideal para ejecutar MS-DOS, Windows 95/98 y software antiguo.

### Instalación en Linux

1. Ejecute el script de instalación:
   ```bash
   chmod +x scripts/install_pcem_linux.sh
   sudo ./scripts/install_pcem_linux.sh
   ```

2. El script realizará lo siguiente:
   - Actualizará los repositorios de su sistema
   - Instalará las dependencias necesarias (SDL2, GTK, etc.)
   - Descargará el código fuente de PCEM
   - Compilará e instalará el emulador

3. Para ejecutar PCEM:
   ```bash
   pcem
   ```

### Instalación en Windows

1. Ejecute PowerShell como administrador:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_pcem.ps1
   ```

2. O use la aplicación .NET:
   - Ejecute `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe`
   - Seleccione la opción 1 para instalar PCEM

### Configuración Básica

Al iniciar PCEM por primera vez, deberá:
1. Seleccionar el tipo de máquina virtual (AT, XT, etc.)
2. Cargar una BIOS o imagen de disco
3. Configurar la memoria RAM emulada
4. Insertar un disco de arranque (ISO o imagen de disco)

## 86box

### ¿Qué es 86box?
86box es un fork moderno de PCem con mejoras y soporte para más hardware. Es más preciso y soporta una mayor variedad de configuraciones de hardware antiguo.

### Instalación en Linux

1. Ejecute el script de instalación:
   ```bash
   chmod +x scripts/install_86box_linux.sh
   sudo ./scripts/install_86box_linux.sh
   ```

2. El script realizará lo siguiente:
   - Actualizará los repositorios de su sistema
   - Instalará las dependencias necesarias
   - Descargará el código fuente de 86box
   - Compilará e instalará el emulador

3. Para ejecutar 86box:
   ```bash
   86box
   ```

### Instalación en Windows

1. Ejecute PowerShell como administrador:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_86box.ps1
   ```

2. O use la aplicación .NET:
   - Ejecute `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe`
   - Seleccione la opción 2 para instalar 86box

### Configuración Básica

Al iniciar 86box por primera vez:
1. Use el gestor de hardware para configurar componentes
2. Cargue una imagen de disco de arranque
3. Configure la CPU y memoria deseadas
4. Seleccione el sistema operativo invitado

## Consejos Adicionales

- Ambos emuladores funcionan mejor con imágenes de disco (IMD, RAW, ISO)
- Para un rendimiento óptimo, asigne suficiente memoria RAM al emulador
- Consulte la documentación oficial para hardware compatible específico
- Mantenga los emuladores actualizados para obtener los mejores resultados

## Soporte

Si tiene problemas durante la instalación:
1. Verifique que cumpla con los requisitos del sistema
2. Asegúrese de tener conexión a internet para descargar los paquetes
3. Consulte los logs de error mostrados durante la instalación
4. Visite los foros oficiales de PCEM y 86box