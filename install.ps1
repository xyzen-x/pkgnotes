# pkgnotes relies on a Linux/macOS package manager (pacman, dpkg, rpm, brew).
# It is not supported on Windows; this script only explains that.
param([switch]$Uninstall)
$ErrorActionPreference = 'Stop'
Write-Host "pkgnotes supports Linux and macOS only (it reads pacman/dpkg/rpm/brew)."
Write-Host "Inside WSL, use: curl -fsSL https://raw.githubusercontent.com/xyzen-x/pkgnotes/main/install.sh | bash"
exit 1
