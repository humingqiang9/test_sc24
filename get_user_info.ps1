# 获取当前用户信息
$currentUserInfo = @{
    "Username" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserProfile" = $env:USERPROFILE
    "FullName" = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    "SID" = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
}

# 输出用户信息
Write-Host "Current User Information:"
Write-Host "Username: $($currentUserInfo.Username)"
Write-Host "User Domain: $($currentUserInfo.UserDomain)"
Write-Host "Computer Name: $($currentUserInfo.ComputerName)"
Write-Host "User Profile: $($currentUserInfo.UserProfile)"
Write-Host "Full Name: $($currentUserInfo.FullName)"
Write-Host "SID: $($currentUserInfo.SID)"

# 创建随机命名的.ps1文件并保存当前用户信息
$randomFileName = "user_info_" + (Get-Random -Maximum 9999) + ".ps1"
$scriptContent = @"
# This file contains current user information
`$currentUserInfo = @{
    "Username" = "$($currentUserInfo.Username)"
    "UserDomain" = "$($currentUserInfo.UserDomain)"
    "ComputerName" = "$($currentUserInfo.ComputerName)"
    "UserProfile" = "$($currentUserInfo.UserProfile)"
    "FullName" = "$($currentUserInfo.FullName)"
    "SID" = "$($currentUserInfo.SID)"
}

# Display user information
Write-Host "User Information:"
foreach (`$key in `$currentUserInfo.Keys) {
    Write-Host "`$key : `$(`$currentUserInfo[`$key])"
}
"@

# 保存到随机命名的.ps1文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8
Write-Host "User information saved to: $randomFileName"