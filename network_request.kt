import kotlinx.coroutines.*
import java.io.File
import java.util.*
import org.jsoup.Jsoup

// 使用Jsoup发起真实的网络请求
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 发起一个真实的网络请求，获取一个网站的标题
            val doc = Jsoup.connect("https://httpbin.org/get").timeout(10000).get()
            "网络请求成功: ${doc.title()} - ${Date()}"
        } catch (e: Exception) {
            "网络请求失败: ${e.message} - ${Date()}"
        }
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    for (i in 0 until 10) {
        sb.append(('a' + random.nextInt(26)).toChar())
    }
    return "${sb}.kt"
}

fun main() = runBlocking {
    println("开始网络请求...")
    
    // 发起网络请求
    val result = performNetworkRequest()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 将结果保存到随机命名的.kt文件中
    File(filePath).writeText(result)
    
    println("网络请求完成，结果已保存到: $filePath")
    println("文件内容: $result")
}