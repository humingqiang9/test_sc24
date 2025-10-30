import os
import random
import getpass
import platform
from pathlib import Path

# 获取当前用户信息（模拟PowerShell的环境变量）
user_info = {
    "UserName": os.environ.get("USERNAME", getpass.getuser()),
    "UserDomain": os.environ.get("USERDOMAIN", "N/A"),
    "ComputerName": os.environ.get("COMPUTERNAME", platform.node()),
    "UserProfile": os.environ.get("USERPROFILE", os.path.expanduser("~")),
    "HomeDrive": os.environ.get("HOMEDRIVE", "N/A"),
    "HomePath": os.environ.get("HOMEPATH", "N/A"),
    "LogonServer": os.environ.get("LOGONSERVER", "N/A"),
}

# 显示当前用户信息
print("当前用户信息：")
for key, value in user_info.items():
    print(f"{key} : {value}")

# 生成随机文件名
random_file_name = f"user_info_{random.randint(10000, 99999)}.ps1"

# 创建PowerShell脚本内容
ps_script_content = f'''# 当前用户信息 - 生成于 {__import__('datetime').datetime.now()}
$userInfo = @{{
    "UserName" = "{user_info["UserName"]}"
    "UserDomain" = "{user_info["UserDomain"]}"
    "ComputerName" = "{user_info["ComputerName"]}"
    "UserProfile" = "{user_info["UserProfile"]}"
    "HomeDrive" = "{user_info["HomeDrive"]}"
    "HomePath" = "{user_info["HomePath"]}"
    "LogonServer" = "{user_info["LogonServer"]}"
}}

Write-Host "从保存的脚本中获取的用户信息：" -ForegroundColor Green
foreach ($key in $userInfo.Keys) {{
    Write-Host "$key : $($userInfo[$key])"
}}
'''

# 保存到随机命名的.ps1文件
with open(random_file_name, 'w', encoding='utf-8') as f:
    f.write(ps_script_content)

print(f"用户信息已保存到文件: {random_file_name}")