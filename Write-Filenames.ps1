param (
    [string]$FolderPath = "$pwd",
    [string]$OutputFile = "$pwd\filenames.txt",
    [string]$OutputFileLinks = "$pwd\filenames-hyperlinks.docx"    
)
# Get all files in the folder (non-recursive)
$Files = Get-ChildItem -Path $FolderPath -File -Recurse

# Create a list of relative paths
$RelativePaths = foreach ($File in $Files) {
    # Use the Replace method to strip the folder path from the start of the full path
    $File.FullName.Replace("$FolderPath\", "- $RelativePath")
}

# Write the relative paths to the output file
$RelativePaths | Out-File -FilePath $OutputFile -Encoding UTF8

Write-Host "Relative file paths written to $OutputFile" -ForegroundColor Green