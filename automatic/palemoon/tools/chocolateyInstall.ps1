$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = 'palemoon'
  fileType      = 'exe'
  url           = 'https://rm-eu.palemoon.org/release/palemoon-35.1.0.win32.installer.exe'
  url64         = 'https://rm-eu.palemoon.org/release/palemoon-35.1.0.win64.installer.exe'

  softwareName  = 'Pale Moon*'

  checksum      = '82b640e64eb6bb987cde7a34692693e83c0ad21c25d3e5624294ebd72db04638'
  checksumType  = 'sha256'
  checksum64    = 'e56f3697d8b7d7bed3f7821aad52b512e82eaa328013ce252ef2e4dfd745ed07'
  checksumType64= 'sha256'

  silentArgs    = "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-"
  validExitCodes= @(0)
}

Install-ChocolateyPackage @packageArgs
