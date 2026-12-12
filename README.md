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

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`windows/PCEMManager/PCEMManager.csproj`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/instaladores-pcem.cmd` / `windows/instaladores-pcem.ps1`, o el proyecto .NET: `windows/PCEMManager/PCEMManager.csproj` | `powershell -ExecutionPolicy Bypass -File windows\instaladores-pcem.ps1 --list` · `windows\instaladores-pcem.cmd` |
| Android (APK) | `android/instaladores-pcem.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/instaladores-pcem.sh` | `bash termux/instaladores-pcem.sh --install` · `bash termux/instaladores-pcem.sh --list` · `bash termux/instaladores-pcem.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/instaladores_pcem · GitLab: https://gitlab.com/BENDER_5000/instaladores_pcem
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
