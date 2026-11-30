$ErrorActionPreference = 'Continue'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  fileType       = 'MSI'
  url            = 'https://github.com/NuvioMedia/NuvioDesktop/releases/download/0.1.40-alpha/Nuvio-Windows-x64-0.1.40-alpha.msi'
  softwareName   = 'nuviodesktop*'
  checksum       = 'A27E852E0B65DA9E3AB9C5056BDB27D3288FF7124F24F9DFA57A824D9482A844'
  checksumType   = 'sha256'
  silentArgs     = '/quiet /qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
