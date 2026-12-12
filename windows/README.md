# Windows — PCEM y 86box Installer Scripts

Versión Windows de este repo.

- Proyecto .NET (Windows): `windows/PCEMManager/PCEMManager.csproj`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\instaladores-pcem.ps1 --list
 windows\instaladores-pcem.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
