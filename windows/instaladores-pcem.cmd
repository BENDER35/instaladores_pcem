@echo off
rem Lanzador Windows para PCEM y 86box Installer Scripts (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0instaladores-pcem.ps1" %*
exit /b %ERRORLEVEL%
