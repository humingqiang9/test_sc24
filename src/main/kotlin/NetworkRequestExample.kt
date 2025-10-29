import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

@OptIn(DelicateCoroutinesApi::class)
suspend fun makeNetworkRequestAndSaveToFile() {
    val client = HttpClient {
        expectSuccess = true
    }
    
    try {
        // 发起网络请求
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin Coroutine Example")
        }
        
        val responseBody = response.bodyAsText()
        
        // 生成随机文件名
        val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 创建包含网络请求结果的Kotlin代码
        val ktContent = """// Generated file: $randomFileName
// Network request result saved at: ${Date()}

object NetworkResult {
    val response = \"\"\"
        $responseBody
    \"\"\".trimIndent()
    
    fun printResponse() {
        println("Network Response:")
        println(response)
    }
}
"""
        
        // 将内容写入文件
        file.writeText(ktContent)
        
        println("Network request completed and saved to: $randomFileName")
        println("Response length: ${responseBody.length} characters")
        
    } catch (e: Exception) {
        println("Error during network request: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}

fun main() = runBlocking {
    // 使用协程发起网络请求
    launch {
        makeNetworkRequestAndSaveToFile()
    }.join()
    
    println("Program completed.")
}