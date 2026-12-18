param([string]$Version = "openssl-3.3")

# Jeder fehlgeschlagene native Befehl (cmake, nmake, perl, git ...) bricht ab.
# Wichtig, weil das Ergebnis direkt danach gecacht wird.
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

Write-Host "Building OpenSSL $Version for ARM64..."

git clone https://github.com/openssl/openssl.git -b $Version C:\build\openssl-src
Set-Location C:\build\openssl-src

$env:PATH = ($env:PATH -split ';' | Where-Object { $_ -notlike '*Strawberry*' }) -join ';'
$env:PATH = "C:\Strawberry\perl\bin;" + $env:PATH

perl Configure VC-WIN64-ARM --prefix=C:\build\openssl-arm64
nmake install_dev

Write-Host "OpenSSL build complete."
