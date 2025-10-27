import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 网络请求模拟函数
suspend fun fetchData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络请求延迟
        delay(1000)
        // 返回模拟数据
        "{\n  \"userId\": 1,\n  \"id\": 1,\n  \"title\": \"delectus aut autem\",\n  \"completed\": false\n}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder("request_result_")
    
    for (i in 1..10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    fileName.append(".kt")
    return fileName.toString()
}

// 将结果保存到随机命名的.kt文件中
suspend fun saveResultToFile(data: String) {
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    withContext(Dispatchers.IO) {
        file.writeText("// 网络请求结果\nval result = \"$data\"\n\nfun main() {\n    println(\"数据已保存: \$result\")\n}")
    }
    
    println("数据已保存到文件: $fileName")
}

// 主函数
fun main() = runBlocking {
    println("开始网络请求...")
    val result = fetchData()
    println("请求完成，正在保存结果...")
    saveResultToFile(result)
    println("完成!")
}