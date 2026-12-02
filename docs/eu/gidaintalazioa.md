# Gida Didaktikoa: PCEM eta 86box-upasturak

## Introduksio

Ezazu PCEM eta 86box emulatzaileak Windows eta Linux sistemas instaurtzera eta konfiguratzeko. Bi hauek x86 emulatzaileak dira, nahiz eta modulo OS ezaketak eta hori huts batean programa run executable bihurtzeko.

## PCEM

### PCEM ea nola da?
PCEM eskuelako PC emulatziadora da, nonzero hardware-a edoizenpekoa emulatzi, ibili IBM PC ATretekata, Pentium II dastoilaren iraupen arte. MS-DOS, Windows 95/98 eta nonzero software izanik azaltzea oso oso ozki da.

### Instalazioa Linuxan

1. Instalatzaile scripta jasotzen:
   ```bash
   chmod +x scripts/install_pcem_linux.sh
   sudo ./scripts/install_pcem_linux.sh
   ```

2. Script hau egin ahal izten:
   - Sistemaren repostorioak eguneratu
   - Azken mota dependencyak installeatu (SDL2, GTK, eta theretoak)
   - PCEM kode-kopurua doanloadatu
   - Ezkutatu eta installeatu emulatzailea

3. PCEM-run jarraitzeko:
   ```bash
   pcem
   ```

### Instalazioa Windowsan

1. PowerShell administratzailea sifatida jalatu:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_pcem.ps1
   ```

2. .NET aplikazioak erabilera:
   - `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe` jalatu
   - Opcion 1 hautatu PCEM installearaz gain

### Konfigurazio Hatzi

PCEM jarraitzeko lehenengo aldaketataraotan:
1. Maschine-a tipoa hautatu (AT, XT, eta theretoak)
2. BIOS edo disk-image doan cargatu
3. Emulatutako RAM-a konfiguratuz
4. Boot disk (ISO edo disk-image) sartu

## 86box

### 86boxea nola da?
86box PCemreno moduko fork da, aldaketak eta hardware-suporte gehiago eskaintzen du. Oso oso egin eta oso hardware-oldea handiagoa sustatu duen emulatziadora da.

### Instalazioa Linuxan

1. Instalatzaile scripta jasotzen:
   ```bash
   chmod +x scripts/install_86box_linux.sh
   sudo ./scripts/install_86box_linux.sh
   ```

2. Script hau egin ahal izten:
   - Sistemaren repostorioak eguneratu
   - Azken mota dependencyak installeatu
   - 86box kode-kopurua doanloadatu
   - Ezkutatu eta installeatu emulatzailea

3. 86box-run jarraitzeko:
   ```bash
   86box
   ```

### Instalazioa Windowsan

1. PowerShell administratzailea jalatu:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\windows\install_86box.ps1
   ```

2. .NET aplikazioa erabilera:
   - `windows\PCEMManager\bin\Debug\net8.0\PCEMManager.exe` jalatu
   - Opcion 2 hautatu 86box installearaz gain

### Konfigurazio Hatzi

86box jarraitzeko lehenengo aldaketataraotan:
1. Hardware-a gestionatzaileak erabiltzen componentetarako konfiguratu
2. Boot disk-image doan cargatu
3. CPU eta memoria konfiguratuz
4. Gastzaile OS hautatu

## Aldaketaren inguruan

- Bi emulatzaileekin disk-imageekin (IMD, RAW, ISO)txertatu ote zudez
- Oso oso performa dostez, emulatzaileagatik gehiagorik RAM jarraitu
- Componentetik kompatibleez gain, Ofisiala gida inkestatu
- Emulatzaileak eguneratu uzten gero, beste guiatzeak gain

## Soportu

Instaurtzera larruak badu:
1. Sisteman eh suitedik ozta zaitut
2. Pakete doanloadatzeko internet konexioa hasieratu
3. Instaurtzerakoan erakutsi duenez error logak ikustu
4. Ofisiala PCEM eta 86box foruek언을
