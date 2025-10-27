#!/usr/bin/perl
# 日志错误统计结果
# 从日志文件: /workspace/sample.log 生成

# 错误统计:
# error: 5
# exception: 1
# warning: 3

# 总错误数: 9

my %error_stats = (
    'error' => 5,
    'exception' => 1,
    'warning' => 3,
);

# 打印统计结果
print "错误统计结果:\n";
foreach my $error_type (sort keys %error_stats) {
    print "$error_type: $error_stats{$error_type}\n";
}
print "总错误数: 9\n";
