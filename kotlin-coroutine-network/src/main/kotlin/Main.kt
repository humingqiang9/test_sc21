import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.random.Random

suspend fun main() {
    // 创建HTTP客户端
    val client = HttpClient(CIO) {
        engine {
            requestTimeout = 5000 // 5秒超时
        }
    }

    try {
        // 使用协程发起网络请求
        val response = withContext(Dispatchers.IO) {
            client.get("https://httpbin.org/json") // 使用一个公开的测试API
        }

        val responseBody = response.bodyAsText()
        println("收到响应: ${responseBody.take(100)}...") // 打印前100个字符

        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/kotlin-coroutine-network/$randomFileName.kt"

        // 将响应内容保存到随机命名的.kt文件中
        File(filePath).writeText("// 网络请求响应内容\nval responseContent = \"\"\"$responseBody\"\"\"")

        println("已将响应保存到文件: $filePath")

    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}

fun generateRandomFileName(): String {
    val charset = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    return "Response_" + (1..10)
        .map { charset.random() }
        .joinToString("")
}