# Blood-AntiBrowser 0.1.0 installer (Windows PowerShell)
param(
    [string]$Version = "v0.1.0",
    [string]$InstallDir = "$env:LOCALAPPDATA\Programs\Blood-AntiBrowser"
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
$Url = "https://github.com/fondpeacecrazy/blood-antibrowser/releases/download/$Version/blood-antibrowser-windows-x86_64.exe"
$Out = Join-Path $InstallDir "blood-antibrowser.exe"

Write-Host "Downloading Blood-AntiBrowser $Version -> $Out"
Invoke-WebRequest -Uri $Url -OutFile $Out
Write-Host "Installed! Add $InstallDir to PATH, or run:"
Write-Host "  `"$Out`" doctor"
Write-Host "  `"$Out`" serve --port 8787"
