@file:DependsOn("kotlinx-coroutines-core:1.10.1")

import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun makeNetworkRequest(): String {
    // 模拟网络延迟
    delay(2000)
    
    // 返回模拟的网络请求结果
    return """{"status": "success", "data": "Hello from simulated network request!", "timestamp": "${'$'}{Date()}"}"""
}

fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder()
    
    // 生成10位随机字符
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${'$'}fileName.kt"
}

runBlocking {
    println("开始发起网络请求...")
    
    // 发起网络请求
    val result = withTimeout(5000) { // 设置5秒超时
        makeNetworkRequest()
    }
    
    println("网络请求完成，结果: $result")
    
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
    
    // 验证文件是否创建成功
    if (file.exists()) {
        println("文件创建成功，内容预览:")
        println(file.readText().take(200) + "...")
    } else {
        println("文件创建失败")
    }
}