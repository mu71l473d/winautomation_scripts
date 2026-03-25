$foldername = Split-Path -Path $pwd -Leaf

Write-Host "[*] Calculating the filehashes in`the current directory:
 $foldername" -ForegroundColor Green
Get-ChildItem -Path $cwd -Recurse -Force -ErrorAction SilentlyContinue | Get-FileHash -Algorithm SHA256 | Format-List | Tee-Object -Append Hashlist-$foldername.log

Write-Host "[*] Logged the information to Hashlist-$foldername.log" -ForegroundColor Green