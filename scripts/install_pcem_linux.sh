#!/bin/bash
# Script de instalación para PCEM en Linux
# Probado en Ubuntu/Debian y derivados

set -e

echo "=== Instalador de PCEM para Linux ==="
echo "Actualizando repositorios..."

# Detectar distribución
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
else
    echo "No se pudo detectar la distribución"
    exit 1
fi

# Dependencias necesarias para PCEM
echo "Instalando dependencias..."
sudo apt-get update
sudo apt-get install -y build-essential git libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev libpciaccess-dev libgtk-3-dev

# Descargar PCEM
echo "Descargando código fuente de PCEM..."
git clone https://github.com/pcem-emulator/pcem.git /tmp/pcem

# Compilar PCEM
echo "Compilando PCEM..."
cd /tmp/pcem
mkdir -p build
cd build
cmake ..
make -j$(nproc)

# Instalar
echo "Instalando PCEM..."
sudo make install

echo "=== PCEM instalado correctamente ==="
echo "Ejecute 'pcem' para iniciar el emulador."