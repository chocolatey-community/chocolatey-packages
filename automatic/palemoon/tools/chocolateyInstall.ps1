$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = 'palemoon'
  fileType      = 'exe'
  url           = 'https://rm-eu.palemoon.org/release/palemoon-35.1.1.win32.installer.exe'
  url64         = 'https://rm-eu.palemoon.org/release/palemoon-35.1.1.win64.installer.exe'

  softwareName  = 'Pale Moon*'

  checksum      = 'b8c9f03bf4d3410bb0e2af48f750f7d38406c7d4ef8edbcb746e84d816aa59cd'
  checksumType  = 'sha256'
  checksum64    = 'e6643ffb5d947f17388daa06b4a093ac43e0af88ad3799dc4294a3f74469475c'
  checksumType64= 'sha256'

  silentArgs    = "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-"
  validExitCodes= @(0)
}

Install-ChocolateyPackage @packageArgs
