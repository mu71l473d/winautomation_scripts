param (
    [Parameter(Mandatory = $true)]
    [string]$FolderPath
)

# Resolve the full path
Write-Host "[*] Checking if folder Exists" -ForegroundColor Green
$FullPath = Resolve-Path $FolderPath

# Check if OneDrive is running
$OneDriveProcess = Get-Process -Name OneDrive -ErrorAction SilentlyContinue
Write-Host "[*] Checking if OneDrive is running." -ForegroundColor Green
if (-not $OneDriveProcess) {
    Write-Host "Starting OneDrive..." -ForegroundColor Yellow
    Start-Process "$env:LOCALAPPDATA\Microsoft\OneDrive\OneDrive.exe"
    Start-Sleep -Seconds 5
}

# Set the folder to always keep on device
try {
    attrib +P -U "$FullPath"
    Write-Host "`n✅ '$FullPath' is now set to 'Always keep on this device'." -ForegroundColor Green
} catch {
    Write-Error "Failed to set folder. Error: $_"
}