$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/teras/Jubler/releases/download/v11.0.0/Jubler-11.0.0-x64.exe'
  checksum64     = '33f9b1e93eeb363498de73d13d390c2e915eb92de248bd02e7ec00446c91548a'
  checksumType64 = 'sha256'
  softwareName   = 'Jubler*'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
