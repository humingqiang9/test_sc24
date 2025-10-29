#!/usr/bin/perl
use strict;
use warnings;

# 日志解析统计结果
# 生成时间: Wed Oct 29 09:38:48 2025
# 源日志文件: '/workspace/example.log'

# 统计结果
my $error_count = 3;
my $warning_count = 1;
my $critical_count = 1;

print "日志统计结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";

# 错误详情
my @error_details = (
    "2023-01-01 10:01:00 ERROR Database connection failed",
    "2023-01-01 10:03:00 ERROR File not found",
    "2023-01-01 10:06:00 ERROR Authentication failed",
);

if (@error_details) {
    print "\n错误详情:\n";
    for my $i (0..$#error_details) {
        print (($i+1) . ". " . $error_details[$i] . "\n");
    }
}
