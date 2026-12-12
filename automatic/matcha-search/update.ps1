Import-Module Chocolatey-AU

function global:au_SearchReplace {
  @{
    ".\tools\chocolateyInstall.ps1" = @{
      "(?i)^(\s*url64bit\s*=\s*)'.*'"       = "`$1'$($Latest.URL64)'"
      "(?i)^(\s*checksum64\s*=\s*)'.*'"     = "`$1'$($Latest.Checksum64)'"
      "(?i)^(\s*checksumType\s*=\s*)'.*'"   = "`$1'$($Latest.ChecksumType)'"
    }
  }
}

function global:au_GetLatest {
  $releaseUrl = 'https://api.github.com/repos/Powerss1/matcha-search-releases/releases/latest'
  $headers = @{ 'User-Agent' = 'Chocolatey-AU matcha-search' }
  if ($env:github_api_key) { $headers['Authorization'] = "Bearer $($env:github_api_key)" }
  $release = Invoke-RestMethod -Uri $releaseUrl -Headers $headers
  $asset = $release.assets | Where-Object { $_.name -like 'MatchaSearch-setup-x64-*.exe' } | Select-Object -First 1
  if (-not $asset) { throw 'Setup asset not found in latest release' }
  if ($asset.name -notmatch '-(?<version>[\d\.]+)\.exe$') { throw "Cannot parse version from $($asset.name)" }
  $version = $Matches['version']

  @{
    URL64    = $asset.browser_download_url
    Version  = $version
    Checksum64 = ($asset.digest -replace '^sha256:', '')
    ChecksumType = 'sha256'
  }
}

Update-Package -ChecksumFor 64
