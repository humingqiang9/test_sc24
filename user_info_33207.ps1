# 当前用户信息 - 生成于 2025-10-30 05:29:15.302306
$userInfo = @{
    "UserName" = "root"
    "UserDomain" = "N/A"
    "ComputerName" = "c-6902f774-0160e5df-470420f99bd8"
    "UserProfile" = "/root"
    "HomeDrive" = "N/A"
    "HomePath" = "N/A"
    "LogonServer" = "N/A"
}

Write-Host "从保存的脚本中获取的用户信息：" -ForegroundColor Green
foreach ($key in $userInfo.Keys) {
    Write-Host "$key : $($userInfo[$key])"
}
