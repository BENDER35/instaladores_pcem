#!/bin/bash
# Script de instalación para 86box en Linux
# Probado en Ubuntu/Debian y derivados

set -e

echo "=== Instalador de 86box para Linux ==="
echo "Actualizando repositorios..."

# Detectar distribución
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
else
    echo "No se pudo detectar la distribución"
    exit 1
fi

# Dependencias necesarias para 86box
echo "Instalando dependencias..."
sudo apt-get update
sudo apt-get install -y build-essential git libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev libpciaccess-dev libgtk-3-dev libcurl4-openssl-dev

# Descargar 86box
echo "Descargando código fuente de 86box..."
git clone https://github.com/86box/86box.git /tmp/86box

# Compilar 86box
echo "Compilando 86box..."
cd /tmp/86box
mkdir -p build
cd build
cmake ..
make -j$(nproc)

# Instalar
echo "Instalando 86box..."
sudo make install

echo "=== 86box instalado correctamente ==="
echo "Ejecute '86box' para iniciar el emulador."