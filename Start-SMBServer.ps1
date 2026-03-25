$currentworkingdir = Get-Location

Write-Host "[*] Starting an SMBserver in $currentworkingdir with username $env:username" -ForegroundColor Green
New-SmbShare -name "share" -Path $currentworkingdir -FullAccess $env:username 