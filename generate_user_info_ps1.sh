#!/bin/bash

# 获取当前用户信息
USERNAME=$(whoami)
USER_ID=$(id -u)
GROUP_ID=$(id -g)
HOME_DIR=$(echo $HOME)
SHELL=$(echo $SHELL)
HOSTNAME=$(hostname)

# 生成随机文件名
RANDOM_FILE="user_info_$(printf '%04d' $((RANDOM % 10000))).ps1"

# 创建PowerShell脚本内容
cat > "$RANDOM_FILE" << EOF
# This file contains current user information
\$currentUserInfo = @{
    "Username" = "$USERNAME"
    "UserID" = "$USER_ID"
    "GroupID" = "$GROUP_ID"
    "HomeDirectory" = "$HOME_DIR"
    "Shell" = "$SHELL"
    "Hostname" = "$HOSTNAME"
}

# Display user information
Write-Host "User Information:"
foreach (\$key in \$currentUserInfo.Keys) {
    Write-Host "\$key : \$(\$currentUserInfo[\$key])"
}
EOF

echo "PowerShell script with user information created: $RANDOM_FILE"
echo "User Information:"
echo "Username: $USERNAME"
echo "User ID: $USER_ID"
echo "Group ID: $GROUP_ID"
echo "Home Directory: $HOME_DIR"
echo "Shell: $SHELL"
echo "Hostname: $HOSTNAME"