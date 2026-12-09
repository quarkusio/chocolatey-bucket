# Generated with JReleaser 1.27.0 at 2026-12-09T21:06:59.341759494Z
$tools = Split-Path $MyInvocation.MyCommand.Definition
$package = Split-Path $tools
$app_home = Join-Path $package 'quarkus-cli-4.0.2'
$app_exe = Join-Path $app_home 'bin/quarkus.bat'

Install-ChocolateyZipPackage `
    -PackageName 'quarkus' `
    -Url 'https://github.com/quarkusio/quarkus/releases/download/4.0.2/quarkus-cli-4.0.2.zip' `
    -Checksum 'b63ede2ce352863ddb24c45f563e28557f4670e560cc435af71c46985b6de497' `
    -ChecksumType 'sha256' `
    -UnzipLocation $package

Install-BinFile -Name 'quarkus' -Path $app_exe
