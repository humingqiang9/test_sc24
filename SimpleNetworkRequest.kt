import kotlinx.coroutines.*
import java.io.File
import kotlin.random.Random

// 模拟网络请求
suspend fun performNetworkRequest(): String {
    println("正在发起网络请求...")
    delay(2000) // 模拟网络延迟
    return """{"status": "success", "message": "请求完成", "timestamp": "${System.currentTimeMillis()}"}"""
}

fun generateRandomFileName(): String {
    val randomString = (1..8)
        .map { ('a'..'z').random() }
        .joinToString("")
    return "NetworkResult_${randomString}.kt"
}

fun main() = runBlocking {
    println("开始执行协程网络请求任务...")
    
    // 在协程中执行网络请求
    val result = async {
        performNetworkRequest()
    }
    
    // 等待结果
    val networkResult = result.await()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText("""// 网络请求结果
// 生成时间: ${java.util.Date()}

val networkResult = \"$networkResult\"

fun main() {
    println("网络请求结果: $networkResult")
}
""")
    
    println("\n网络请求结果已保存到文件: $randomFileName")
    println("文件内容预览:\n${file.readText()}")
    
    println("\n任务完成！")
}