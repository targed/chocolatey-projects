$ErrorActionPreference = 'Continue'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  fileType       = 'MSI'
  url            = 'https://github.com/NuvioMedia/NuvioDesktop/releases/download/0.1.42-alpha/Nuvio-Windows-x64-0.1.42-alpha.msi'
  softwareName   = 'nuviodesktop*'
  checksum       = 'CF46DE2DD87DC0779C399727E8BAD90255894739C72D810649FAC6829A14DAA5'
  checksumType   = 'sha256'
  silentArgs     = '/quiet /qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
