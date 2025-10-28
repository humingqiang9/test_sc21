import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

// 使用Ktor客户端发起网络请求
suspend fun fetchNetworkData(): String {
    val client = HttpClient()
    try {
        // 使用一个简单的公共API来获取数据
        val response: String = client.get("https://httpbin.org/json").bodyAsText()
        return response
    } catch (e: Exception) {
        println("Network error: ${e.message}")
        // 如果网络请求失败，返回一些默认数据
        return "Network request failed: ${e.message}"
    } finally {
        client.close()
    }
}

fun main() = runBlocking {
    try {
        println("Making network request...")
        val result = fetchNetworkData()
        println("Received data (first 100 chars): ${result.take(100)}...")
        
        // 生成随机文件名
        val randomFileName = "RandomFile_${(10000..99999).random()}.kt"
        
        // 将结果保存到随机命名的.kt文件中
        val file = File(randomFileName)
        file.writeText("""
            // Generated file with network response
            fun getNetworkResult(): String {
                return ${'"'}${'"'}${'"'}
                $result
                ${'"'}${'"'}${'"'}
            }
            
            fun main() {
                println("Network result: ${'$'}{getNetworkResult().take(100)}...")
            }
        """.trimIndent())
        
        println("Data saved to $randomFileName")
    } catch (e: Exception) {
        println("Error: ${e.message}")
    }
}