# install-cli-tools.ps1
# Installs fast, agent-friendly CLI tools via winget on Windows

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Error "winget is not available on PATH. Install App Installer from the Microsoft Store first."
}

$packages = @(
    "BurntSushi.ripgrep.MSVC",
    "sharkdp.fd",
    "jqlang.jq",
    "MikeFarah.yq",
    "ast-grep.ast-grep"
)

Write-Host "==> Installing agent CLI tools via winget..." -ForegroundColor Cyan

foreach ($pkg in $packages) {
    Write-Host "  [+] Installing $pkg..." -ForegroundColor Yellow
    winget install --id $pkg --exact --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "winget exited with code $LASTEXITCODE for $pkg (may already be installed)."
    }
}

Write-Host "==> Done! Restart your terminal so PATH picks up the new binaries." -ForegroundColor Green
