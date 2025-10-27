import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    
    // 将数据保存到.dart文件中
    final file = File(randomFileName);
    await file.writeAsString('''
// Generated file: $randomFileName
// Fetched from: $url
// Generated at: ${DateTime.now()}

const String networkData = r"""${response.body}""";

// End of file
''');
    
    print('Data saved to: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('Error fetching or saving data: $e');
    rethrow;
  }
}

/// 示例使用方法
void main() async {
  try {
    // 示例URL - 使用JSONPlaceholder API
    final fileName = await fetchNetworkDataAndSave('https://jsonplaceholder.typicode.com/posts/1');
    print('Successfully saved data to $fileName');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}