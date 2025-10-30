#!/bin/bash

# 内存使用情况报告
# 生成时间: $(date)

echo "系统内存使用情况:"
free -h

echo ""
echo "详细内存信息:"
cat /proc/meminfo

echo ""
echo "内存使用率前10的进程:"
ps aux --sort=-%mem | head -11
