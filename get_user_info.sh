#!/bin/bash

# 获取当前用户信息
current_user=$(whoami)
current_user_info=$(getent passwd $current_user)
current_uid=$(id -u $current_user)
current_gid=$(id -g $current_user)
current_groups=$(groups $current_user)

# 生成随机文件名
random_filename=$(mktemp --suffix=.ps1)

# 创建包含用户信息的脚本内容（虽然扩展名是.ps1，但实际是bash脚本）
cat > "$random_filename" << EOF
# This is a PowerShell-like script (but it's actually a bash script since PowerShell is not available on this system)
# Current User Information:
# Username: $current_user
# User Info: $current_user_info
# UID: $current_uid
# GID: $current_gid
# Groups: $current_groups
EOF

echo "Current user information has been saved to: $random_filename"
echo "Note: File has .ps1 extension but contains bash-readable content since PowerShell is not available in this environment."
cat "$random_filename"