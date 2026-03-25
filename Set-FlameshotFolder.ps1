$param1=$args[0]

$flameshotlocation = "$env:APPDATA\flameshot\flameshot.ini"
$file = Get-Content "$env:APPDATA\flameshot\flameshot.ini"
$line = $file | Select-String savePath= | Select-Object -ExpandProperty Line
$fullsavepath = "savePath=$pwd/"
$savepath = $fullsavepath.Trim()

if ($param1 -eq $null) {
    Write-Host "[*] No parameter provided. Using $pwd as the flameshot location" -ForegroundColor Green
    if ($line -eq $null) {
        Write-Host "[*] savePathString Not Found in the flameshot.ini config file" -ForegroundColor Red
        Write-Host "[*] Trying to add the location manually to savePath=$pwd" -ForegroundColor Green
        Add-Content -Path $flameshotlocation -Value $savepath
        #flameshot has some weird behaviour on Windows and requires the path to not use \, but / instead. Most likely linux first and then ported to windows. 
        #so the line below replaces all backward slashes with a forward slash.
        ($file) | ForEach-Object {$_.Replace("\","/")} | Set-Content $flameshotlocation
    }else {
        Write-Host "[*] savePathString found, overwriting it." -ForegroundColor Green
        (Get-Content "$env:APPDATA\flameshot\flameshot.ini") | ForEach-Object {$_.Replace($line,$savepath)} | Set-Content $flameshotlocation
        (Get-Content "$env:APPDATA\flameshot\flameshot.ini") | ForEach-Object {$_.Replace("\","/")} | Set-Content $flameshotlocation
    }

}
else {
    Write-Host "[*] Save location parameter provided. Using $param1 as the flameshot location" -ForegroundColor Green
        $fullsavepath = "savePath=$param1"
        $savepath = $fullsavepath.Trim()
        if ($line -eq $null) {
            Write-Host "[*] savePathString not Found in the flameshot.ini config file" -ForegroundColor Red
            Write-Host "[*] Trying to add the location manually to savePath=$param1" -ForegroundColor Green
            Add-Content -Path $flameshotlocation -Value $savepath
            ($file) | ForEach-Object {$_.Replace("\","/")} | Set-Content $flameshotlocation
        }else {
            Write-Host "[*] savePathString found, overwriting it." -ForegroundColor Green
            (Get-Content "$env:APPDATA\flameshot\flameshot.ini") | ForEach-Object {$_.Replace($line,$savepath)} | Set-Content $flameshotlocation
            (Get-Content "$env:APPDATA\flameshot\flameshot.ini") | ForEach-Object {$_.Replace("\","/")} | Set-Content $flameshotlocation
        }
}

($file) | ? {$_.trim() -ne "" } | Set-Content $flameshotlocation

Write-Host "[*] Showing flameshot.ini for a sanity check" -ForegroundColor Green
Get-Content "$env:APPDATA\flameshot\flameshot.ini"