Write-Host "[*] Usage is Start-RDPKali.ps1 <usernamekali> <ipaddress>" -ForegroundColor Green
Write-Host "[*] E.g. Start-RDPKali.ps1 rene 10.2.10.108" -ForegroundColor Green

param($p1, $p2)


ssh -i C:\$Env:HOMEPATH\.ssh\id_rsa $p1@$p2 'vncserver -geometry 1920x1080 -name kiwa-kali-rene -alwaysshared -depth 24 :1'
ssh -i C:\$Env:HOMEPATH\.ssh\id_rsa -L 5901:localhost:5901 $p1@$p2 


