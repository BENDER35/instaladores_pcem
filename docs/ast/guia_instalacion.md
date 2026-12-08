# Guía Didáctica de Instalación: PCEM y 86box

## Introducción

Esta guía explicará cómo instalar y configurar PCEM y 86box n Sistema Windows y Linux. Ambos son emuladores de hardware x86 que permeten ejecutar sistemas operativos antigos y software dende esa plataforma.

## PCEM

### ¿Qué ye PCEM?
PCEM ye un emulador de PC que emula hardware de computadores antiguos, des la clásica IBM PC AT hasta sistemas basados en Pentium II. Ye ideal pa ejecutar MS-DOS, Windows 95/98 y software antiguu.

### Instalación en Linux

1. Ejecute'l script d'instalación:
   ```bash
   chmod +x scripts/install_pcem_linux.sh
   sudo ./scripts/install_pcem_linux.sh
   ```

2. El script facerá lo siguiente:
   - Actualizará los repositorios del so sistema
   - Instalará les dependencies necesaries (SDL2, GTK, etc.)
   - Descargará'l códigu fonte de PCEM
   - Compilará e instalara'l emulador

3. Pa executar PCEM:
   ```bash
   pcem
   ```

### Instalación en Windows

1. Ejecute PowerShell como administrador:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_pcem.ps1
   ```

2. O use'l aplicación .NET:
   - Ejecute `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe`
   - Seleccione la opción 1 pa instalar PCEM

### Configuración Básica

Al LLantar PCEM pola primer vegada, va tolver:
1. Seleccionar'l tipu de máquina virtual (AT, XT, etc.)
2. Cargar una BIOS o imagen de discu
3. Configurar la memoria RAM emulada
4. Insertar un discu de arrantzari (ISO o imagen de discu)

## 86box

### ¿Qué ye 86box?
86box ye un fork modernu de PCem con mellores y soportu pa más hardware. Ye más preciso y soporta una mayor variedad de configuraciones d'hardware antiguu.

### Instalación en Linux

1. Ejecute'l script d'instalación:
   ```bash
   chmod +x scripts/install_86box_linux.sh
   sudo ./scripts/install_86box_linux.sh
   ```

2. El script facerá lo siguiente:
   - Actualizará los repositorios del so sistema
   - Instalará les dependencies necesaries
   - Descargará'l códigu fonte de 86box
   - Compilará e instalara'l emulador

3. Pa ejecutar 86box:
   ```bash
   86box
   ```

### Instalación en Windows

1. Ejecute PowerShell como administrador:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_86box.ps1
   ```

2. O use'l aplicación .NET:
   - Ejecute `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe`
   - Seleccione la opción 2 pa instalar 86box

### Configuración Básica

Al LLantar 86box pola primer vegada:
1. Use'l gestor d'hardware pa configurar componentes
2. Cargue una imagen de discu de arrantzari
3. Configure la CPU y memoria
4. Seleccione'l sistema operativo convidáu

## Aldaketeneríos Adicionales

- Bi emuladores funcionen millor con imagénes de discu (IMD, RAW, ISO)
- Pa un rendimientu óptimu, asigne suficiencia memoria RAM al emulador
- Consulte'l documentación oficial pa'l hardware compatible específicu
- Mantenga los emuladores actualizaos pa consiguir resultes mejores

## Soporte

Si tien problemas durante'l instalar:
1. Verifique que cumpla colaos requisitos del sistema
2. Asegúrese de tener conexión a internet pa descargar los paquetes
3. Consulte los logs d'error mostrados durante'l instalar
4. Visite los foros oficiales de PCEM y 86box