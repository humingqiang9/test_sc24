import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

fun makeNetworkRequestAndSaveToFile() {
    try {
        // 创建HTTP客户端
        val client = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(10))
            .build()
        
        // 创建HTTP请求
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/get"))
            .timeout(Duration.ofSeconds(30))
            .header("User-Agent", "Kotlin Network Request Example")
            .GET()
            .build()
        
        // 发起同步请求
        val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
        
        val responseBody = response.body()
        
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

fun main() {
    NetworkResult.printResponse()
}
"""
        
        // 将内容写入文件
        file.writeText(ktContent)
        
        println("Network request completed and saved to: $randomFileName")
        println("Response length: ${responseBody.length} characters")
        println("Response status: ${response.statusCode()}")
        
    } catch (e: Exception) {
        println("Error during network request: ${e.message}")
        e.printStackTrace()
    }
}

fun main() {
    makeNetworkRequestAndSaveToFile()
    println("Program completed.")
}