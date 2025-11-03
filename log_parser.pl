#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出目录]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_dir = $ARGV[1] || '.';

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误计数
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查是否包含错误关键词（不区分大小写）
    if ($line =~ /error|exception|failure|fatal|critical|emergency|alert|emergency/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 统计警告
    if ($line =~ /warning|warn/i) {
        $warning_count++;
    }
    
    # 统计严重错误
    if ($line =~ /critical|fatal|emergency|alert/i) {
        $critical_count++;
    }
}

close($fh);

# 生成随机文件名
my $random_filename = generate_random_filename();
my $output_path = "$output_dir/$random_filename";

# 创建输出Perl脚本
open(my $out_fh, '>', $output_path) or die "无法创建输出文件 '$output_path': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 错误统计结果\n";
print $out_fh "# 从日志文件: $log_file\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# 统计结果\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \$total_warnings = $warning_count;\n";
print $out_fh "my \$total_critical = $critical_count;\n\n";
print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志文件: $log_file\\n\";\n";
print $out_fh "print \"错误总数: \$total_errors\\n\";\n";
print $out_fh "print \"警告总数: \$total_warnings\\n\";\n";
print $out_fh "print \"严重错误总数: \$total_critical\\n\\n\";\n";

print $out_fh "# 错误详情\n";
if (@error_lines) {
    print $out_fh "print \"错误详情:\\n\";\n";
    for my $i (0..$#error_lines) {
        my $escaped_line = $error_lines[$i];
        $escaped_line =~ s/\\/\\\\/g;  # 转义反斜杠
        $escaped_line =~ s/"/\\"/g;    # 转义双引号
        print $out_fh "print \"  $i. $escaped_line\\n\";\n";
    }
} else {
    print $out_fh "print \"未发现错误。\\n\";\n";
}

close($out_fh);

print "统计完成！结果已保存到: $output_path\n";
print "错误总数: $error_count\n";
print "警告总数: $warning_count\n";
print "严重错误总数: $critical_count\n";