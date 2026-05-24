# Jarvis Copilot — one-command installer for Windows (PowerShell)
# Usage (run as Administrator or user):
#   irm https://raw.githubusercontent.com/dronaprod/jarvis_copilot/main/release/install.ps1 | iex
#   Or with a specific version:
#   $env:VERSION="v1.6.0"; irm .../install.ps1 | iex

param(
    [string]$Version = $env:VERSION,
    [string]$InstallDir = $env:JARVIS_INSTALL_DIR
)

$ErrorActionPreference = "Stop"
$Repo = "drona-jarvis-org/jarvis-copilot-releases"
$BinaryName = "jarvis.exe"
$Platform = "windows-x86_64"

Write-Host "🤖 Jarvis Copilot installer" -ForegroundColor Cyan
Write-Host "   Platform: $Platform"

# Resolve version
if (-not $Version -or $Version -eq "latest") {
    Write-Host "   Fetching latest release..."
    $rel = Invoke-RestMethod "https://api.github.com/repos/$Repo/releases/latest"
    $Version = $rel.tag_name
}
Write-Host "   Version:  $Version"

$Asset = "jarvis-$Platform.exe"
$Url = "https://github.com/$Repo/releases/download/$Version/$Asset"

# Determine install directory
if (-not $InstallDir) {
    $IsAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    if ($IsAdmin) {
        $InstallDir = "C:\Windows\System32"
    } else {
        $InstallDir = "$env:LOCALAPPDATA\Programs\Jarvis"
    }
}
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

$Dest = Join-Path $InstallDir $BinaryName

Write-Host ""
Write-Host "⬇️  Downloading from: $Url" -ForegroundColor Yellow
try {
    Invoke-WebRequest -Uri $Url -OutFile $Dest -UseBasicParsing
} catch {
    Write-Host "❌ Download failed: $_" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Installed to: $Dest" -ForegroundColor Green

# Add to PATH if not already there
$CurrentPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($CurrentPath -notlike "*$InstallDir*") {
    [Environment]::SetEnvironmentVariable("Path", "$CurrentPath;$InstallDir", "User")
    Write-Host "   Added $InstallDir to user PATH"
    Write-Host "   Restart your terminal or run: `$env:Path += ';$InstallDir'"
}

Write-Host ""
Write-Host "🚀 Quick start:" -ForegroundColor Cyan
Write-Host "   jarvis configure -m ollama --ollama-model-name qwen3.5:4b --set-default"
Write-Host "   jarvis configure -m litellm --litellm-url http://localhost:8000 --litellm-model gpt-4o --set-default"
Write-Host "   jarvis configure -m bedrock --bedrock-region us-east-1 --set-default"
Write-Host '   jarvis "what is my disk usage?"'
Write-Host "   jarvis --monitor all"
Write-Host ""
Write-Host "📖 Docs: https://github.com/drona-jarvis-org/jarvis-copilot-releases" -ForegroundColor Cyan
