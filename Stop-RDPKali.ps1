Write-Host "[*] Usage is Stop-RDPKali.ps1 <usernamekali> <ipaddress>" -ForegroundColor Green
Write-Host "[*] E.g. Stop-RDPKali.ps1 rene 10.2.10.108" -ForegroundColor Green

param($p1, $p2)


ssh -i C:\$Env:HOMEPATH\.ssh\id_rsa $p1@$p2 'vncserver -kill :1'
ssh -i C:\$Env:HOMEPATH\.ssh\id_rsa $p1@$p2 'vncserver -kill :2'
ssh -i C:\$Env:HOMEPATH\.ssh\id_rsa $p1@$p2 'vncserver -kill :3'
ssh -i C:\$Env:HOMEPATH\.ssh\id_rsa $p1@$p2 'vncserver -kill :4'

