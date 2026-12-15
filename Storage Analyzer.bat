@echo off
rem Double-click to start the Storage Analyzer UI. Close this window to stop it.
title Storage Analyzer
cd /d "%~dp0"
rem Not the default 8765: other local tools use that port.
set PORT=8799

if not exist ".venv\Scripts\storage-analyzer.exe" (
    echo Storage Analyzer is not set up yet. See README.md for the install steps.
    pause
    exit /b 1
)

rem Already running: just open the UI.
netstat -ano -p TCP | findstr /c:"127.0.0.1:%PORT% " | findstr LISTENING >nul
if not errorlevel 1 (
    start "" http://127.0.0.1:%PORT%
    exit /b 0
)

echo Close this window to stop Storage Analyzer.
".venv\Scripts\storage-analyzer.exe" serve --port %PORT% %*
if errorlevel 1 pause
