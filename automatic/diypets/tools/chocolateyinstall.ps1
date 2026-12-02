$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = 'diypets'
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/smresponsibilities/diypets/releases/download/v0.4.1/diypets-x86_64-pc-windows-msvc.zip'
  checksum64     = '798D893F142EEBAD0D19D8D1CBE6278BE010BB50C6BD8247F307F9DE355330C2'
  checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs