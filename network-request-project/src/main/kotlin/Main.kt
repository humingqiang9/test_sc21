package net.req.example

import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.util.*

// 网络请求示例函数
suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
    // 创建OkHttpClient实例
    val client = OkHttpClient()
    
    // 创建请求
    val request = Request.Builder()
        .url("https://httpbin.org/get")  // 使用一个测试API
        .build()
    
    // 执行请求并获取响应
    try {
        val response = client.newCall(request).execute()
        val responseBody = response.body?.string()
        response.close()
        "网络请求结果: $responseBody"
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${'$'}fileName.kt"
}

fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 发起网络请求
    val result = withTimeout(10000) { // 设置10秒超时
        makeNetworkRequest()
    }
    
    println("网络请求完成")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText("""
        // 网络请求结果保存文件
        // 生成时间: ${'$'}{Date()}
        
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println("网络请求结果: ${'$'}{getNetworkResult()}")
        }
    """.trimIndent())
    
    println("已将网络请求结果保存到文件: $randomFileName")
}