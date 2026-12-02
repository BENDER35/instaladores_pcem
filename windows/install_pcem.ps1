<#
.SYNOPSIS
Instalador de PCEM para Windows

.DESCRIPTION
Este script descarga e instala PCEM en Windows.
Requiere privilegios de administrador.
#>

function Install-Pcem {
    param(
        [string]$InstallPath = "$env:USERPROFILE\pcem"
    )

    Write-Host "=== Instalador de PCEM para Windows ===" -ForegroundColor Cyan

    # Verificar si estamos ejecutando como administrador
    if (-NOT [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent().IsInRole([Security.Principal.WindowsBuiltinRole] "Administrator")) {
        Write-Warning "Se recomienda ejecutar este script como Administrador"
    }

    # Crear directorio de instalación
    if (-Not (Test-Path -Path $InstallPath)) {
        New-Item -ItemType Directory -Path $InstallPath -Force | Out-Null
    }

    Write-Host "Descargando código fuente de PCEM..." -ForegroundColor Yellow

    # Clonar repositorio
    cd $InstallPath
    git clone https://github.com/pcem-emulator/pcem.git . 2>&1 | Write-Progress -PercentComplete 0 -Status "Clonando PCEM..."

    Write-Host "Compilando PCEM con Visual Studio..." -ForegroundColor Yellow

    # Intentar compilar con MSBuild
    $msbuild = "C:\Program Files (x86)\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\msbuild.exe"
    if (-Not (Test-Path -Path $msbuild)) {
        $msbuild = "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\msbuild.exe"
    }

    if (Test-Path -Path $msbuild) {
        & $msbuild pcem.sln /t:Build /p:Configuration=Release
    } else {
        Write-Warning "MSBuild no encontrado. Instale Visual Studio o use WSL para compilar."
    }

    Write-Host "=== PCEM instalado en $InstallPath ===" -ForegroundColor Green
}

# Ejecutar función
Install-Pcem
}