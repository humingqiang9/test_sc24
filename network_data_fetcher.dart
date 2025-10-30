import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data. Status code: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String fileExtension = '.dart';
    String fileName = '${randomFileName}${fileExtension}';
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    String filePath = '$saveDirectory/$fileName';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('Data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error occurred while fetching or saving data: $e');
    rethrow;
  }
}

/// 生成随机文件名的辅助函数
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  // 生成10位随机字符作为文件名
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return 'data_${buffer.toString()}';
}

/// 使用示例
Future<void> main() async {
  // 示例URL - 您可以替换为任何有效的URL
  String url = 'https://httpbin.org/json'; // 这是一个返回JSON的测试API
  
  try {
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}