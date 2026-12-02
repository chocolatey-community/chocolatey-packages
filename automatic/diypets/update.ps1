import-module au

function global:au_SearchReplace {
  @{
    'legal\VERIFICATION.txt' = @{
      'Go to <\S+?/releases/tag/v[\d.]+>' = "Go to <https://github.com/smresponsibilities/diypets/releases/tag/$($Latest.Version)>"
      'download/v[\d.]+/diypets-x86_64-pc-windows-msvc.zip' = "download/$($Latest.Version)/diypets-x86_64-pc-windows-msvc.zip"
      'checksum64:\s+\w+' = "checksum64: $($Latest.Checksum64)"
    }
    'tools\chocolateyinstall.ps1' = @{
      'releases/download/v[\d.]+/diypets-x86_64-pc-windows-msvc.zip' = "releases/download/$($Latest.Version)/diypets-x86_64-pc-windows-msvc.zip"
      'checksum64\s*=\s*''\w+''' = "checksum64     = '$($Latest.Checksum64)'"
    }
    'diypets.nuspec' = @{
      '<version>[\d.]+</version>' = "<version>$($Latest.Version)</version>"
    }
  }
}

function global:au_GetLatest {
  $latestRelease = Get-GithubRelease -Repository 'smresponsibilities/diypets' -Latest
  $url64 = 'https://github.com/smresponsibilities/diypets/releases/download/' + $latestRelease.tag_name + '/diypets-x86_64-pc-windows-msvc.zip'
  return @{
    Version      = $latestRelease.tag_name.TrimStart('v')
    URL64        = $url64
    ReleaseNotes = 'https://github.com/smresponsibilities/diypets/releases/tag/' + $latestRelease.tag_name
  }
}

update -ChecksumFor 64