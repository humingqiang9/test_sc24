# PowerShell script that generates another PowerShell script with current user information

# Get current user information
$currentUser = $env:USERNAME
$userDomain = $env:USERDOMAIN
$computerName = $env:COMPUTERNAME
$homePath = "$($env:HOMEDRIVE)$($env:HOMEPATH)"

# Create content for the new PowerShell script
$scriptContent = @"
# Generated PowerShell script with user information
# Created on: $(Get-Date)

`$userInfo = @{
    Username = "$currentUser"
    UserDomain = "$userDomain"
    ComputerName = "$computerName"
    HomePath = "$homePath"
    CurrentDate = "$(Get-Date)"
}

# Display user information
Write-Host "User Information:"
Write-Host "-----------------"
Write-Host "Username: `$(`$userInfo.Username)"
Write-Host "User Domain: `$(`$userInfo.UserDomain)"
Write-Host "Computer Name: `$(`$userInfo.ComputerName)"
Write-Host "Home Path: `$(`$userInfo.HomePath)"
Write-Host "Generated on: `$(`$userInfo.CurrentDate)"

# Return the user info object
return `$userInfo
"@

# Generate a random filename for the new .ps1 file
$randomFileName = "UserInfo_" + (Get-Random -Maximum 100000).ToString() + ".ps1"
$fullPath = Join-Path $PSScriptRoot $randomFileName

# Write the content to the new file
Set-Content -Path $fullPath -Value $scriptContent -Encoding UTF8

Write-Host "PowerShell script with user information created: $fullPath"
Write-Host "Script content:"
Write-Host $scriptContent