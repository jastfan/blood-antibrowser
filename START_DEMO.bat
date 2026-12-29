@echo off
title BloodSkin Console
setlocal
cd /d "%~dp0"
if exist "bloodskin.exe" (
    set "BIN=bloodskin.exe"
) else (
    echo bloodskin.exe not found in %cd%. Build with: blood build bloodskin.main -o bloodskin.exe
    pause
    exit /b 1
)
"%BIN%" doctor
echo.
echo Starting BloodSkin Console on http://127.0.0.1:8787/__ui ...
start "" "http://127.0.0.1:8787/__ui"
"%BIN%" serve --port 8787
