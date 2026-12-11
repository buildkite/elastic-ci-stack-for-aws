# Stop script execution when a non-terminating error occurs
$ErrorActionPreference = "Stop"

# Use bounded retries for Chocolatey installs.
Set-Alias choco-install 'C:\packer-temp\scripts\choco-install.ps1'

# Source centralized version definitions
. "C:\Windows\Temp\versions.ps1"

Write-Output "Installing chocolatey package manager"
Set-ExecutionPolicy Bypass -Scope Process -Force
Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))

Write-Output "Installing jq"
choco-install -y jq
If ($lastexitcode -ne 0) { Exit $lastexitcode }

Write-Output "Installing AWS CLI v2 $AWS_CLI_WINDOWS_VERSION..."
$tempDir = New-TemporaryFile | %{ Remove-Item $_; New-Item -ItemType Directory -Path $_ }
$msiPath = Join-Path $tempDir "AWSCLIV2.msi"
$msiUrl = "https://awscli.amazonaws.com/AWSCLIV2-$AWS_CLI_WINDOWS_VERSION.msi"
Invoke-WebRequest -Uri $msiUrl -OutFile $msiPath
Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$msiPath`" /quiet" -Wait
Remove-Item -Recurse -Force $tempDir
If ($lastexitcode -ne 0) { Exit $lastexitcode }

Write-Output "Installing Git for Windows"
choco-install -y git --version=$GIT_VERSION
If ($lastexitcode -ne 0) { Exit $lastexitcode }

# Windows Server 2025 Schannel supports hybrid post-quantum key exchange (ML-KEM)
# from KB5099536 (build 26100.33158, July 2026) but leaves it off by default.
# Put x25519_mlkem768 first. The classical groups stay enabled, so peers without
# PQ support still connect. Windows Server 2022 does not support these groups.
# The base build always starts from the latest AMI, and the stack test checks
# that Schannel negotiates X25519MLKEM768.
# See https://github.com/buildkite/elastic-ci-stack-for-aws/issues/2050
If ([Environment]::OSVersion.Version.Build -ge 26100) {
  Write-Output "Enabling the x25519_mlkem768 TLS group in Schannel"
  Enable-TlsEccCurve -Name "x25519_mlkem768" -Position 0
}

# Sanitize Git and AWS CLI's embedded PEM bundles independently of Windows trust.
& 'C:\ProgramData\Buildkite\trust\check-trust.ps1' -Sanitize

Write-Output "Installing nssm"
choco-install -y nssm
If ($lastexitcode -ne 0) { Exit $lastexitcode }

# Make `Update-SessionEnvironment` available
Write-Output "Importing the Chocolatey profile module"
$ChocolateyInstall = Convert-Path "$((Get-Command choco).path)\..\.."
Import-Module "$ChocolateyInstall\helpers\chocolateyProfile.psm1"

Write-Output "Refreshing the current PowerShell session's environment"
Update-SessionEnvironment

# The '/GitAndUnixToolsOnPath' install parameter was appending Git for Windows paths to the system's PATH
# This caused the 'C:\Windows\system32\sort.exe' command to be used by buildkite plugins instead of
# the desired GNU coreutils '/usr/bin/sort.exe' included in Git for Windows.
# 'C:\Windows\system32\sort.exe' appends '\r\n' for each line of output instead of just '\n'.
# The unexpected '\r' breaks the parsing of some buildkite plugins including the docker-login plugin.
$gitExecPath = & 'C:\Program Files\Git\cmd\git.exe' --exec-path
If ($lastexitcode -ne 0) { Exit $lastexitcode }
$gitBin = Join-Path (Split-Path (Split-Path $gitExecPath)) 'bin'
Write-Output "Prepending '$gitBin' and 'C:\Program Files\Git\usr\bin' to the system's PATH"
$oldpath = (Get-ItemProperty -Path 'Registry::HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager\Environment' -Name PATH).Path
$newpath = "$gitBin;C:\Program Files\Git\usr\bin;$oldpath"
Set-ItemProperty -Path 'Registry::HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager\Environment' -Name PATH -Value $newpath

# Set autocrlf to false so we don't end up with mismatched line endings
git config --system core.autocrlf false
If ($lastexitcode -ne 0) { Exit $lastexitcode }

# disable Git Credential Manager for Windows so it doesn't interfere with buildkite's secrets plugin
git config --system --unset credential.helper
If ($lastexitcode -ne 0) { Exit $lastexitcode }

Write-Output "Configuring awscli to use v4 signatures..."
$Env:AWS_CONFIG_FILE = "C:\buildkite-agent\.aws\config"
$Env:AWS_SHARED_CREDENTIALS_FILE = "C:\buildkite-agent\.aws\credentials"
aws configure set s3.signature_version s3v4
If ($lastexitcode -ne 0) { Exit $lastexitcode }
Remove-Item -Path Env:AWS_CONFIG_FILE
Remove-Item -Path Env:AWS_SHARED_CREDENTIALS_FILE
