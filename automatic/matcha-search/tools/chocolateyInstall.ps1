$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/Powerss1/matcha-search-releases/releases/download/v1.1.15/MatchaSearch-setup-x64-1.1.15.exe'
  softwareName   = 'Matcha Search*'
  checksum64     = 'db068a0bc5b516fa8fa127b250ca52c1c15a1a38b45c919e7e84585f9e5b70ad'
  checksumType   = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
