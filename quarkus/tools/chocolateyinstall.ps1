# Generated with JReleaser 1.3.0 at 2026-12-02T08:53:54.029013329Z
$tools = Split-Path $MyInvocation.MyCommand.Definition
$package = Split-Path $tools
$app_home = Join-Path $package 'quarkus-cli-3.40.2'
$app_exe = Join-Path $app_home 'bin/quarkus.bat'

Install-ChocolateyZipPackage `
    -PackageName 'quarkus' `
    -Url 'https://github.com/quarkusio/quarkus/releases/download/3.40.2/quarkus-cli-3.40.2.zip' `
    -Checksum 'e4b862bb75d4a43bde15cc716f8a50838275ecc9908cf23d2fd916130d230817' `
    -ChecksumType 'sha256' `
    -UnzipLocation $package

Install-BinFile -Name 'quarkus' -Path $app_exe
