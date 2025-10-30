# 网络数据获取和保存工具

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能特性

- 异步获取指定URL的数据
- 生成随机文件名保存数据
- 错误处理机制
- 支持自定义保存目录

## 依赖项

此项目需要以下依赖项：
- `http: ^0.13.5`

## 如何使用

1. 首先确保已安装Dart SDK
2. 在项目根目录运行 `dart pub get` 获取依赖
3. 运行程序：`dart network_data_fetcher.dart`

## 代码结构

- `fetchAndSaveNetworkData(String url, {String? directory})` - 主要的异步函数，用于获取网络数据并保存到文件
- `_generateRandomFileName()` - 生成随机文件名的辅助函数
- `main()` - 示例使用方法

## 自定义使用

您可以修改示例URL或调用`fetchAndSaveNetworkData`函数来获取您需要的网络数据。