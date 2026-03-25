param (
    [Parameter(Mandatory = $true)]
    [string]$ExcelFilePath,

    [Parameter(Mandatory = $false)]
    [string]$WatermarkText = "CONFIDENTIAL"
)

Write-Host '[*] A script to automatically generate a watermark..' -ForegroundColor Green

# Resolve to absolute path if needed
try {
    $resolvedPath = (Resolve-Path -Path $ExcelFilePath -ErrorAction Stop).Path
} catch {
    Write-Error "❌ Cannot find the specified Excel file: '$ExcelFilePath'"
    exit 1
}

# Create an Excel COM object
$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false

# Open the workbook
$workbook = $excel.Workbooks.Open($resolvedPath)

# Loop through all worksheets
foreach ($sheet in $workbook.Sheets) {
    # Delete existing watermark shape if present
    foreach ($shape in @($sheet.Shapes)) {
        if ($shape.Name -eq "Watermark") {
            $shape.Delete()
        }
    }

    # Add shape with text (acts like a WordArt watermark)
    $shape = $sheet.Shapes.AddShape(
        1,     # msoTextOrientationHorizontal (rectangle)
        100,   # Left
        100,   # Top
        400,   # Width
        200    # Height
    )

    # Set watermark text and style
    $shape.TextFrame.Characters().Text = $WatermarkText
    $shape.TextFrame.HorizontalAlignment = -4108  # Center
    $shape.TextFrame.VerticalAlignment = -4108    # Middle
    $shape.TextFrame2.TextRange.Font.Size = 36
    $shape.TextFrame2.TextRange.Font.Name = "Arial"
    $shape.TextFrame2.TextRange.Font.Bold = $true

    # Style the shape
    $shape.Fill.ForeColor.RGB = 14277081  # Light gray RGB(200,200,200)
    $shape.Line.Visible = $false
    $shape.Rotation = 45
    $shape.LockAspectRatio = $true
    $shape.Name = "Watermark"
    $shape.ZOrder(5)  # Send to back
}

# Save and close
$workbook.Save()
$workbook.Close($true)
$excel.Quit()

# Release COM objects
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($sheet) | Out-Null
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($workbook) | Out-Null
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
[GC]::Collect()
[GC]::WaitForPendingFinalizers()

Write-Output "✅ Watermark '$WatermarkText' added to all sheets in '$resolvedPath'"-ForegroundColor Green