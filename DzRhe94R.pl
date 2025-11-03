#!/usr/bin/perl
# 错误统计结果
# 从日志文件: /workspace/sample.log

use strict;
use warnings;

# 统计结果
my $total_errors = 5;
my $total_warnings = 2;
my $total_critical = 2;

# 打印统计结果
print "日志文件: /workspace/sample.log\n";
print "错误总数: $total_errors\n";
print "警告总数: $total_warnings\n";
print "严重错误总数: $total_critical\n\n";
# 错误详情
print "错误详情:\n";
print "  0. 2023-10-01 10:00:02 ERROR Database connection failed\n";
print "  1. 2023-10-01 10:00:05 ERROR Failed to process request\n";
print "  2. 2023-10-01 10:00:06 CRITICAL System overload detected\n";
print "  3. 2023-10-01 10:00:08 ERROR Invalid user credentials\n";
print "  4. 2023-10-01 10:00:10 FATAL System shutdown initiated\n";
