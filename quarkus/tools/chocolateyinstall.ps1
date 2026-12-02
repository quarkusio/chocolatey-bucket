# Generated with JReleaser 1.3.0 at 2026-12-02T08:46:52.862020824Z
$tools = Split-Path $MyInvocation.MyCommand.Definition
$package = Split-Path $tools
$app_home = Join-Path $package 'quarkus-cli-3.33.5'
$app_exe = Join-Path $app_home 'bin/quarkus.bat'

Install-ChocolateyZipPackage `
    -PackageName 'quarkus' `
    -Url 'https://github.com/quarkusio/quarkus/releases/download/3.33.5/quarkus-cli-3.33.5.zip' `
    -Checksum 'e9cf4f2ce8b4d3e5a420531701a026c7f630490d892fc948d459b17230447754' `
    -ChecksumType 'sha256' `
    -UnzipLocation $package

Install-BinFile -Name 'quarkus' -Path $app_exe
