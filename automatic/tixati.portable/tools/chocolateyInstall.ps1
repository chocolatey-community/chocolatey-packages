$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName   = 'tixati.portable'
  url           = 'https://download.tixati.com/tixati-3.46-1.win32-standalone.zip'
  checksum      = 'a0791c91a4530b96bd1a584c710fe6a3fbde2f965d32f0b05f8f9f6a6b30685f'
  url64         = 'https://download.tixati.com/tixati-3.46-1.win64-standalone.zip'
  checksum64    = 'a61560722e16cb8b62573b04dc22b6f61f01807b0dcbebf97307196554c51f93'
  checksumType  = 'sha256'
  unzipLocation = $toolsPath
}
Install-ChocolateyZipPackage @packageArgs

$files = get-childitem $toolsPath -include *.exe -recurse
foreach ($file in $files) {
  if ($file.name -ne "tixati.exe") {
    New-Item "$file.ignore" -type file -force | Out-Null
  }
}
