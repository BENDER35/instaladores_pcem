# PCEM y 86box Installer Scripts

Scripts y herramientas para instalar PCEM y 86box en Windows y Linux.

## Descripción

Este proyecto contiene scripts y una aplicación .NET para facilitar la instalación y compilación de PCEM y 86box, dos emuladores de hardware x86 populares.

## Estructura del Proyecto

```
instaladores_pcem/
├── scripts/              # Scripts de instalación bash para Linux
│   ├── install_pcem_linux.sh
│   └── install_86box_linux.sh
├── windows/              # Herramientas para Windows
│   ├── install_pcem.ps1     # PowerShell script para PCEM
│   ├── install_86box.ps1   # PowerShell script para 86box
│   └── PCEMManager/         # Aplicación .NET para Windows
│       ├── PCEMManager.csproj
│       └── Program.cs
└── docs/                 # Documentación en múltiples idiomas
    ├── es/               # Español
    ├── en/               # English
    └── eu/               # Euskera (Bable)
```

## Requisitos Previos

### Linux
- Ubuntu/Debian o distribución derivada
- Conexión a internet
- Privilegios de administrador (sudo)

### Windows
- Windows 10/11
- Visual Studio 2022 (para compilar desde código fuente)
- .NET 8 Runtime (para ejecutar PCEMManager)

## Instalación

### En Linux
```bash
# Clonar el repositorio
git clone https://github.com/tu-usuario/instaladores_pcem.git
cd instaladores_pcem

# Dar permisos de ejecución a los scripts
chmod +x scripts/*.sh

# Ejecutar instalador de PCEM
./scripts/install_pcem_linux.sh

# Ejecutar instalador de 86box
./scripts/install_86box_linux.sh
```

### En Windows
1. Ejecutar PowerShell como administrador
2. Ejecutar: `.\windows\install_pcem.ps1`
3. O usar la aplicación .NET: `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe`

## Licencia

MIT