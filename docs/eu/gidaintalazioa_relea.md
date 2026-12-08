# ZIP-relea euskaraz itxi

## 1. Opzioa: Manuela bistaratu

1. Proiektoren fitxategiak zip-a batean komprimatu:
   ```bash
   zip -r instaladores_pcem.zip . --exclude "*.git*" --exclude "*.git/**"
   ```

2. `instaladores_pcem.zip` fitxategia GitHub-ren repositoriara itzuli:
   - GitHub repositorioren "Releases" tabera joan
   - "Draft a new release" clickatu
   - Titulo eta deskribapak eta bete
   - ZIP fitxategia asset bezala itxarte
   - Iria tentativea publicatuz

## 2. Opzioa: GitHub CLIs erabilera

1. Ezazu CLI-ak GitHub-en, fuerteez baita:
   ```bash
   sudo apt-get install gh
   ```

2. Aztertatu:
   ```bash
   gh auth login
   ```

3. Release-create:
   ```bash
   gh release create v1.0.0 instaladores_pcem.zip \
     --title "PCEM eta 86box Installer v1.0.0" \
     --body "PCEM eta 86box instal-lagun zatikete Windows eta Linux sistemetarako, Espainiera, Ingelesera eta Bablean dokumentatutako documentationean."
   ```

## Releaseren kaupenak

Release batera hautatutako fitxategiak:
- `README.md` - Projekto deskribapen penpotza
- `docs/es/guia_instalacion.md` - Didaktikoa guida Espanyolara
- `docs/en/guide_installation.md` - Ingelesera mentapena
- `docs/eu/gidaintalazioa.md` - Euskera mentapena
- `scripts/install_pcem_linux.sh` - PCEM-install lagun Linux-ra
- `scripts/install_86box_linux.sh` - 86box-install lagun Linux-ra
- `windows/install_pcem.ps1` - PowerShell script Windows PCEM-ra
- `windows/install_86box.ps1` - PowerShell script Windows 86box-ra
- `windows/PCEMManager/` - .NET aplikazioa Windows instalak gestionatzeko
- `scripts/mirror_sync.sh` - Automatikoki sinhronizatako script
- `scripts/verify_mirror.sh` - Automatikoki sinhronizazioa verify-tako script