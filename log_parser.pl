#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . ".pl";
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件进行读取
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误计数
my %error_count;
my $total_errors = 0;

while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误关键词的行（可根据需要调整）
    if ($line =~ /error|ERROR|Error|failed|FAILED|Failed|exception|EXCEPTION|Exception|warning|WARNING|Warning/i) {
        # 提取错误类型
        if ($line =~ /(error|ERROR|Error|failed|FAILED|Failed|exception|EXCEPTION|Exception|warning|WARNING|Warning)/i) {
            my $error_type = lc($1);
            $error_count{$error_type}++;
            $total_errors++;
        }
    }
}

close($fh);

# 生成随机文件名
my $output_file = generate_random_filename();

# 将统计结果写入随机命名的.pl文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志错误统计结果\n";
print $out_fh "# 从日志文件: $log_file 生成\n\n";
print $out_fh "# 错误统计:\n";

foreach my $error_type (sort keys %error_count) {
    print $out_fh "# $error_type: $error_count{$error_type}\n";
}

print $out_fh "\n# 总错误数: $total_errors\n";

# 创建一个Perl哈希来存储错误统计
print $out_fh "\nmy \%error_stats = (\n";
foreach my $error_type (sort keys %error_count) {
    print $out_fh "    '$error_type' => $error_count{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"错误统计结果:\\n\";\n";
print $out_fh "foreach my \$error_type (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$error_type: \$error_stats{\$error_type}\\n\";\n";
print $out_fh "}\n";
print $out_fh "print \"总错误数: $total_errors\\n\";\n";

close($out_fh);

print "日志解析完成!\n";
print "错误统计已保存到: $output_file\n";
print "总错误数: $total_errors\n";

if ($total_errors > 0) {
    print "详细统计:\n";
    foreach my $error_type (sort keys %error_count) {
        print "  $error_type: $error_count{$error_type}\n";
    }
} else {
    print "未发现错误。\n";
}