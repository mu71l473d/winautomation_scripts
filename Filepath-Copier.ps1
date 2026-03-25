# Get current directory
$path = (Get-Location).Path

# Get current username
$user = $env:USERNAME

# Build the user profile path
$userProfilePath = "C:\Users\$user"

# Replace username with %USERNAME% if path is under the user profile
if ($path -like "$userProfilePath*") {
    $path = $path -replace [regex]::Escape($userProfilePath), 'C:\Users\%USERNAME%'
}

# Copy to clipboard
$path | Set-Clipboard

# Optional feedback
Write-Host "Copied to clipboard:" -ForegroundColor Green
Write-Host $path -ForegroundColor Yellow