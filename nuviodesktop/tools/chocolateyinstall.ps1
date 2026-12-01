$ErrorActionPreference = 'Continue'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  fileType       = 'MSI'
  url            = 'https://github.com/NuvioMedia/NuvioDesktop/releases/download/0.1.41-alpha/Nuvio-Windows-x64-0.1.41-alpha.msi'
  softwareName   = 'nuviodesktop*'
  checksum       = 'E7714894AA832C9D1818A8A7CDF5D6F112C6DD1294A966EBA038CD994CCE18F0'
  checksumType   = 'sha256'
  silentArgs     = '/quiet /qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
