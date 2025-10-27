# Kotlin协程网络请求示例

本项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 项目结构

```
network-request-app/
├── src/main/kotlin/Main.kt          # 主程序文件
├── build.gradle.kts               # Gradle构建文件
├── gradle.properties              # Gradle属性配置
└── settings.gradle.kts            # Gradle设置
```

## 代码说明

### Main.kt
主程序文件包含以下功能：
1. `fetchData()` - 模拟网络请求函数（使用协程）
2. `generateRandomFileName()` - 生成随机文件名
3. `saveResultToFile()` - 将结果保存到随机命名的.kt文件
4. `main()` - 主函数，协调整个流程

### 依赖
项目依赖于 `kotlinx-coroutines-core` 库来支持协程功能。

## 运行方法

### 方法1：使用Gradle
```bash
cd network-request-app
./gradlew run
```

### 方法2：直接编译运行
```bash
# 编译
kotlinc -cp ".:kotlinx-coroutines-core-1.6.4.jar" src/main/kotlin/Main.kt -include-runtime -d app.jar

# 运行
java -jar app.jar
```

## 功能说明

1. 程序启动后会模拟一个网络请求（使用协程和延迟）
2. 请求完成后，程序会生成一个随机文件名（格式：request_result_xxxxxxxxxx.kt）
3. 将网络请求结果保存到该文件中
4. 文件内容包含请求结果和一个简单的main函数

## 示例输出

程序运行时会输出类似以下内容：
```
开始网络请求...
请求完成，正在保存结果...
数据已保存到文件: request_result_a1b2c3d4e5.kt
完成!
```

生成的.kt文件内容类似：
```kotlin
// 网络请求结果
val result = "{\n  \"userId\": 1,\n  \"id\": 1,\n  \"title\": \"delectus aut autem\",\n  \"completed\": false\n}"

fun main() {
    println("数据已保存: $result")
}
```

## 注意事项

- 在实际项目中，`fetchData()` 函数应替换为真实的网络请求实现（如使用Ktor或OkHttp）
- 本示例使用模拟数据来演示协程和文件保存功能
- 随机文件名确保每次运行都会生成不同的输出文件