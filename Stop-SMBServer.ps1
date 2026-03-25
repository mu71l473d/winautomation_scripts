Write-Host "[*] Removing the share named share" -ForegroundColor Green
Remove-SmbShare -name share

Write-Host "[*] Listing all leftover shares" -ForegroundColor Green
Get-SmbShare