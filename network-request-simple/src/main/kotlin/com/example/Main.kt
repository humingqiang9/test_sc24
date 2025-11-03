package com.example

import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.random.Random

// 创建HTTP客户端
val client = HttpClient()

suspend fun performNetworkRequest(): String {
    return try {
        // 发起网络请求（这里使用一个示例API）
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin App")
        }
        "网络请求成功: ${response.bodyAsText()}"
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

fun generateRandomFileName(): String {
    val randomString = (1..8)
        .map { ('a'..'z').random() }
        .joinToString("")
    return "NetworkResult_${randomString}.kt"
}

fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 发起网络请求
    val result = withTimeout(10000) { // 10秒超时
        performNetworkRequest()
    }
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText("""// 网络请求结果
val networkResult = "$result"

fun main() {
    println("网络请求结果: $networkResult")
}
""")
    
    println("网络请求结果已保存到文件: $randomFileName")
    println("文件内容:\n${file.readText()}")
    
    // 关闭HTTP客户端
    client.close()
}