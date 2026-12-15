$ErrorActionPreference = 'Continue'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  fileType       = 'MSI'
  url            = 'https://github.com/NuvioMedia/NuvioDesktop/releases/download/0.1.44-beta/Nuvio-Windows-x64-0.1.44-beta.msi'
  softwareName   = 'nuviodesktop*'
  checksum       = '667D9B4246A810BC6FB9D34FB5423CD0C8F458E5E81CBBADF4BF62509903B8D5'
  checksumType   = 'sha256'
  silentArgs     = '/quiet /qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
