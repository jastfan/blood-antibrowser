@echo off
title Blood-AntiBrowser Console
setlocal
cd /d "%~dp0"
if exist "blood-antibrowser.exe" (
    set "BIN=blood-antibrowser.exe"
) else (
    echo blood-antibrowser.exe not found in %cd%. Build with: blood build antibrowser.main -o blood-antibrowser.exe
    pause
    exit /b 1
)
"%BIN%" doctor
echo.
echo Starting Blood-AntiBrowser Console on http://127.0.0.1:8787/__ui ...
start "" "http://127.0.0.1:8787/__ui"
"%BIN%" serve --port 8787
