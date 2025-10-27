#!/bin/bash

# 获取当前用户信息
current_user=$(whoami)
current_uid=$(id -u $current_user)
current_gid=$(id -g $current_user)
current_groups=$(groups $current_user)

# 生成随机文件名
random_filename=$(mktemp --suffix=.ps1)

# 创建PowerShell格式的脚本内容
cat > "$random_filename" << 'EOF'
# PowerShell script to get current user information
Write-Host "Current User Information:"

# Get current user details
$current_user = $env:USERNAME
$currentUserDetails = Get-LocalUser -Name $current_user -ErrorAction SilentlyContinue

Write-Host "Username: $current_user"
if ($currentUserDetails) {
    Write-Host "Full Name: $($currentUserDetails.FullName)"
    Write-Host "Description: $($currentUserDetails.Description)"
    Write-Host "Enabled: $($currentUserDetails.Enabled)"
    Write-Host "Password Expires: $($currentUserDetails.PasswordExpires)"
}

# Get user SID
$userSID = (Get-WmiObject Win32_UserAccount | Where-Object {$_.Name -eq $current_user}).SID
Write-Host "SID: $userSID"

# Get current user's group memberships
$groups = Get-LocalGroup | Where-Object { (Get-LocalGroupMember $_.Name -ErrorAction SilentlyContinue) | Where-Object {$_.Name -eq "$env:COMPUTERNAME\$current_user"} }
Write-Host "Groups:"
foreach ($group in $groups) {
    Write-Host "  - $($group.Name)"
}
EOF

echo "PowerShell script has been saved to: $random_filename"
echo "Note: This is actual PowerShell script content, but it can only run in a Windows environment with PowerShell installed."