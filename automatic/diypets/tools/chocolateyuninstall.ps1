$ErrorActionPreference = 'Stop'

# Remove the shims created by Install-ChocolateyZipPackage.
$executables = @('diypets', 'diypets-settings', 'diypets-creator')
foreach ($exe in $executables) {
  Remove-BinFile -PackageName 'diypets' -Name $exe
}