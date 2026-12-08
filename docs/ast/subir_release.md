# ZIP-relea asturianizu itxi

## 1. Opzioa: Manuela bistaratu

1. Comprima los archivos del proyecto:
   ```bash
   zip -r instaladores_pcem.zip . --exclude "*.git*" --exclude "*.git/**"
   ```

2. Suba el archivo `instaladores_pcem.zip` a GitHub:
   - Vaya a la pestaña "Releases" en su repositorio de GitHub
   - Haga clic en "Draft a new release"
   - Agregue un título y descripción
   - Suba el archivo ZIP como asset
   - Publíque la release

## 2. Opzioa: GitHub CLIs erabilera

1. Instale la CLI de GitHub si aún no tiene:
   ```bash
   sudo apt-get install gh
   ```

2. Autentíquese:
   ```bash
   gh auth login
   ```

3. Cree la release:
   ```bash
   gh release create v1.0.0 instaladores_pcem.zip \
     --title "PCEM y 86box Installer v1.0.0" \
     --body "Release con scripts de instalación para PCEM y 86box en Windows y Linux, con documentación en español, inglés y bable."
   ```

## Contenido de la Release

La release incluye:
- `README.md` - Descripción general del proyecto
- `docs/ast/guia_instalacion.md` - Guía didáctica en asturiano
- `docs/es/guia_instalacion.md` - Guía didáctica en español
- `docs/en/guide_installation.md` - Installation guide in English
- `docs/eu/gidaintalazia.md` - Didaktikoa guida euskera
- `scripts/install_pcem_linux.sh` - Script de instalación para PCEM en Linux
- `scripts/install_86box_linux.sh` - Script de instalación para 86box en Linux
- `windows/install_pcem.ps1` - PowerShell script para PCEM en Windows
- `windows/install_86box.ps1` - PowerShell script para 86box en Windows
- `windows/PCEMManager/` - Aplicación .NET para gestionar instalaciones en Windows
- `scripts/mirror_sync.sh` - Script de sincronización automática
- `scripts/verify_mirror.sh` - Script de verificación del mirror