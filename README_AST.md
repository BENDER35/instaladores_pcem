# Scripts instaladores de PCEM y 86box

Scripts y ferramientes pa instalar PCEM y 86box en Windows y Linux.

## Descripción

Esti proyeutu inclúi scripts d'instalación y una aplicación .NET que faciliten
la instalación y compilación de PCEM y 86box, dos emuladores de hardware x86
muncho conocíos.

## Estructura del proyeutu

```
instaladores_pcem/
├── scripts/              # Scripts bash d'instalación pa Linux
│   ├── install_pcem_linux.sh
│   └── install_86box_linux.sh
├── windows/              # Ferramientes pa Windows
│   ├── install_pcem.ps1     # Script PowerShell pa PCEM
│   ├── install_86box.ps1    # Script PowerShell pa 86box
│   └── PCEMManager/         # Aplicación .NET pa Windows
│       ├── PCEMManager.csproj
│       └── Program.cs
├── termux/               # Llanzador de llinia de comandos pa Termux
├── android/              # Interfaz Android (WebView + ponte a Termux)
└── docs/                 # Documentación en dellos idiomes
    ├── es/               # Castellanu
    ├── en/               # Inglés
    └── ast/              # Asturianu (bable)
```

## Requisitos

### Linux
- Ubuntu/Debian o una distribución derivada
- Conexón a internet
- Permisos d'alministrador (sudo)

### Windows
- Windows 10/11
- .NET 8 Runtime (pa executar PCEMManager) o la versión autocontenida de la
  páxina de releases (nun fai falta runtime)

## Instalación

### Linux
```bash
git clone https://github.com/BENDER35/instaladores_pcem.git
cd instaladores_pcem

chmod +x scripts/*.sh

./scripts/install_pcem_linux.sh
./scripts/install_86box_linux.sh
```

### Windows
1. Abre PowerShell como alministrador.
2. Executa `.\windows\install_pcem.ps1` o `.\windows\install_86box.ps1`.
3. O bien descarga la compilación autocontenida de `PCEMManager` na páxina de
   releases y executa `PCEMManager.exe`.

## Android y Termux
- **Interfaz Android**: `android/` contién una app nativa WebView qu'amuesa los
  instaladores disponibles y pue unviar comandos a Termux.
- **CLI Termux**: `termux/instaladores-pcem.sh` detecta los programes del
  proyeutu y executa'l que elixas.

Compila l'APK con `bash android/build.sh` (fai falta Android SDK build-tools
35.0.0 y JDK 17/21).

## Llicencia

MIT
