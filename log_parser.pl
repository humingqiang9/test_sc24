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
    return $random_name . '.pl';
}

# 函数：解析日志并统计错误
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        die "错误: 日志文件 '$log_file' 不存在!\n";
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!\n";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查是否包含错误关键词
        if ($line =~ /error|ERROR|Error/i) {
            $error_count++;
            push @error_lines, $line;
        } 
        elsif ($line =~ /warning|WARNING|Warning/i) {
            $warning_count++;
        }
        elsif ($line =~ /critical|CRITICAL|Critical/i) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    return ($error_count, $warning_count, $critical_count, \@error_lines);
}

# 主程序
print "Perl日志解析器\n";
print "==============\n";

# 获取日志文件路径
print "请输入要解析的日志文件路径 (或按Enter使用示例日志): ";
my $input = <STDIN>;
chomp $input;

my $log_file;
if ($input eq '') {
    # 创建一个示例日志文件
    $log_file = '/workspace/example.log';
    open(my $fh, '>', $log_file) or die "无法创建示例日志文件: $!\n";
    print $fh "2023-01-01 10:00:00 INFO Application started\n";
    print $fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:02:00 WARNING Low memory\n";
    print $fh "2023-01-01 10:03:00 ERROR File not found\n";
    print $fh "2023-01-01 10:04:00 INFO User login\n";
    print $fh "2023-01-01 10:05:00 CRITICAL Server overload\n";
    print $fh "2023-01-01 10:06:00 ERROR Authentication failed\n";
    close($fh);
    print "已创建示例日志文件: $log_file\n";
} else {
    $log_file = $input;
}

# 解析日志文件
my ($error_count, $warning_count, $critical_count, $error_lines) = parse_log_and_count_errors($log_file);

# 输出统计结果
print "\n解析结果:\n";
print "----------\n";
print "错误 (Error) 数量: $error_count\n";
print "警告 (Warning) 数量: $warning_count\n";
print "严重 (Critical) 数量: $critical_count\n";

if (@$error_lines > 0) {
    print "\n错误详情:\n";
    print "----------\n";
    for my $i (0..$#$error_lines) {
        print ($i+1) . ". " . $error_lines->[$i] . "\n";
    }
}

# 生成随机文件名
my $random_filename = generate_random_filename();
my $output_file = "/workspace/$random_filename";

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!\n";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n";
print $out_fh "\n";
print $out_fh "# 日志解析统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "\n";
print $out_fh "# 统计结果\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n";
print $out_fh "\n";
print $out_fh "print \"日志统计结果:\\n\";\n";
print $out_fh "print \"错误数量: \$error_count\\n\";\n";
print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
print $out_fh "print \"严重错误数量: \$critical_count\\n\";\n";
print $out_fh "\n";
print $out_fh "# 错误详情\n";
print $out_fh "my \@error_details = (\n";
foreach my $error (@$error_lines) {
    print $out_fh "    \"" . $error . "\",\n";
}
print $out_fh ");\n";
print $out_fh "\n";
print $out_fh "if (\@error_details) {\n";
print $out_fh "    print \"\\n错误详情:\\n\";\n";
print $out_fh "    for my \$i (0..\$#error_details) {\n";
print $out_fh "        print (\$i+1) . \". \" . \$error_details[\$i] . \"\\n\";\n";
print $out_fh "    }\n";
print $out_fh "}\n";

close($out_fh);

print "\n统计结果已保存到随机命名的Perl脚本: $output_file\n";
print "您可以使用 'perl $output_file' 命令来运行此脚本查看结果。\n";