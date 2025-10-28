import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] - 要获取数据的网络地址
/// 返回生成的文件路径
Future<String> getNetworkDataAndSave(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 请求成功，获取响应数据
      String data = response.body;
      print('成功获取数据，长度: ${data.length} 字符');
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(data);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return 'data_$randomString';
}

/// 主函数，用于测试
void main() async {
  // 示例：获取一个公开API的数据
  try {
    // 使用JSONPlaceholder作为示例API
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await getNetworkDataAndSave(url);
    print('文件已成功创建: $savedFilePath');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}