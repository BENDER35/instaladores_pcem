<#
.SYNOPSIS
Instalador de 86box para Windows

.DESCRIPTION
Este script descarga e instala 86box en Windows.
Requiere privilegios de administrador.
#>

function Install-86box {
    param(
        [string]$InstallPath = "$env:USERPROFILE\86box"
    )

    Write-Host "=== Instalador de 86box para Windows ===" -ForegroundColor Cyan

    # Verificar si estamos ejecutando como administrador
    if (-NOT [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent().IsInRole([Security.Principal.WindowsBuiltinRole] "Administrator")) {
        Write-Warning "Se recomienda ejecutar este script como Administrador"
    }

    # Crear directorio de instalación
    if (-Not (Test-Path -Path $InstallPath)) {
        New-Item -ItemType Directory -Path $InstallPath -Force | Out-Null
    }

    Write-Host "Descargando código fuente de 86box..." -ForegroundColor Yellow

    # Clonar repositorio
    cd $InstallPath
    git clone https://github.com/86box/86box.git . 2>&1 | Write-Progress -PercentComplete 0 -Status "Clonando 86box..."

    Write-Host "Compilando 86box con Visual Studio..." -ForegroundColor Yellow

    # Intentar compilar con MSBuild
    $msbuild = "C:\Program Files (x86)\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\msbuild.exe"
    if (-Not (Test-Path -Path $msbuild)) {
        $msbuild = "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\msbuild.exe"
    }

    if (Test-Path -Path $msbuild) {
        & $msbuild 86box.sln /t:Build /p:Configuration=Release
    } else {
        Write-Warning "MSBuild no encontrado. Instale Visual Studio o use WSL para compilar."
    }

    Write-Host "=== 86box instalado en $InstallPath ===" -ForegroundColor Green
}

# Ejecutar función
Install-86box
}