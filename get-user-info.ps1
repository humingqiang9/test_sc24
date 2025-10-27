# PowerShell script to get current user information and save to a randomly named file

# Get current user information
$userInfo = Get-LocalUser -Name $env:USERNAME -ErrorAction SilentlyContinue
if ($userInfo -eq $null) {
    # Fallback for domain accounts or other scenarios
    $userInfo = @{
        Name = $env:USERNAME
        AccountType = "User"
        Enabled = $true
        LastLogon = (Get-WmiObject -Class Win32_LogonSession | Where-Object {$_.LogonId -eq (Get-WmiObject -Class Win32_Process -Filter "ProcessId = $PID").GetOwnerSid().sid} | Select-Object -First 1).ConvertToDateTime((Get-WmiObject -Class Win32_ComputerSystem).LastLogon)
    }
}

# Create a random filename
$randomName = "UserInfo_" + (Get-Random -Maximum 10000).ToString() + ".ps1"
$filePath = Join-Path $PSScriptRoot $randomName

# Prepare user information to save
$output = "Current User Information:`n"
$output += "------------------------`n"
$output += "Username: $($env:USERNAME)`n"
$output += "User Domain: $($env:USERDOMAIN)`n"
$output += "Computer Name: $($env:COMPUTERNAME)`n"
$output += "Home Directory: $($env:HOMEDRIVE)$($env:HOMEPATH)`n"

if ($userInfo.Name) {
    $output += "Full Name: $($userInfo.FullName)`n"
    $output += "Description: $($userInfo.Description)`n"
    $output += "Enabled: $($userInfo.Enabled)`n"
    $output += "Password Last Set: $($userInfo.PasswordLastSet)`n"
    $output += "Last Logon: $($userInfo.LastLogon)`n"
}

# Save the information to the randomly named file
$output | Out-File -FilePath $filePath -Encoding UTF8

Write-Host "User information saved to: $filePath"
Write-Host $output