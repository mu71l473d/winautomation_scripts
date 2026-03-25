
Write-Host '[*] A script to automatically generate a password. If a pdf is provided in $1, it will automatically try to encrypt the report with the password.' -ForegroundColor Green
Write-Host "[*] Generating and displaying the password" -ForegroundColor Green

function Generate-RandomPassword {
    param (
        [Parameter(Mandatory)]
        [int] $length
    )
 
    $charSet = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()'.ToCharArray()
 
    $rng = New-Object System.Security.Cryptography.RNGCryptoServiceProvider
    $bytes = New-Object byte[]($length)
  
    $rng.GetBytes($bytes)
  
    $result = New-Object char[]($length)
  
    for ($i = 0 ; $i -lt $length ; $i++) {
        $result[$i] = $charSet[$bytes[$i]%$charSet.Length]
    }
 
    return -join $result
}
 
$password = Generate-RandomPassword 13

Write-Host "[*] The directory is: $directory" -ForegroundColor Green
Write-Host "[*] The password is shown below. Saving the password to $linuxdirectory/passwd.txt" -ForegroundColor Green
echo $password > passwd.txt
type "passwd.txt" 

$param1=$args[0]

Write-Host "[*] Checking for Qpdf to password protect the file"

if ((Get-Command "qpdf.exe") -eq $null) 
{ 
    Write-Host "[*] qpdf.exe was not found. It is recommended to install it with winget: winget install qpdf" -ForegroundColor Red
    exit 
}else {
    Write-Host "[*] Qpdf found. Continuing." -ForegroundColor Green 
}

if ($param1) {
    Write-Host "[*] Encrypting pdf" -ForegroundColor Green
    $reportname = $param1.Replace(".\", "") 	 
    qpdf.exe --encrypt $password $password 256 -- "$reportname" "protected_$reportname"
 } else { 
    Write-Host "[*] Not encrypting the document since no file was provided." -ForegroundColor Red
  }


