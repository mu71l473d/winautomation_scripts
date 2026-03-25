# Install script to easily install winautomation_scripts
Write-Host "[*] Asking for admin privileges" -ForegroundColor Green
if(!([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] 'Administrator')) {
    Start-Process -FilePath PowerShell.exe -Verb Runas -ArgumentList "-File `"$($MyInvocation.MyCommand.Path)`"  `"$($MyInvocation.MyCommand.UnboundArguments)`""
    Exit
   }

#install the right tools
Write-Host "[*] Installing git" -ForegroundColor Green
winget install Git.Git

#cloning directory to C:\winautomation_scripts
Write-Host "[*] Cloning directory from DevOps" -ForegroundColor Green
git clone https://KiwaCyberOps@dev.azure.com/KiwaCyberOps/Kiwa%20Cyberteam%20Development/_git/winautomation_scripts C:\winautomation_scripts\

#add folder to the path
Write-Host "[*] Add winautomation_scripts to the PATH" -ForegroundColor Green
$CurrentPATH = ([Environment]::GetEnvironmentVariable("PATH")).Split(";")
$NewPATH = ($CurrentPATH + "C:\winautomation_scripts\") -Join ";"
[Environment]::SetEnvironmentVariable("PATH", $NewPath, [EnvironmentVariableTarget]::Machine)
