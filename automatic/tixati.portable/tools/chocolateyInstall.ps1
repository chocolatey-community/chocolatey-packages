$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName   = 'tixati.portable'
  url           = 'https://download.tixati.com/tixati-3.45-1.win32-standalone.zip'
  checksum      = '95cbffd64b58266584ab2c14db957d453a57c982e8847d0b023efbaf4b114e0f'
  url64         = 'https://download.tixati.com/tixati-3.45-1.win64-standalone.zip'
  checksum64    = '5825cc164665ca0d5bcdcca1533c17c87d13fc4b7a2581e7b96735c82143c499'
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
