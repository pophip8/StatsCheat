@echo off
setlocal
if "%~1"=="" (
    powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0tools\OriginalWar.ps1" -Action Menu
) else (
    powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0tools\OriginalWar.ps1" %*
)
if errorlevel 1 (
    if "%~1"=="" pause
    exit /b 1
)
