# This file contains current user information
$currentUserInfo = @{
    "Username" = "root"
    "UserID" = "0"
    "GroupID" = "0"
    "HomeDirectory" = "/root"
    "Shell" = "/bin/bash"
    "Hostname" = "c-6901d712-0160e5df-da00f3aacdbd"
}

# Display user information
Write-Host "User Information:"
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}
