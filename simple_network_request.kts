import kotlinx.coroutines.*

// 模拟网络请求
suspend fun fetchNetworkData(): String {
    println("Making network request...")
    delay(1000) // 模拟网络延迟
    return """{
    "url": "https://httpbin.org/json",
    "args": {},
    "headers": {
        "Accept": "*/*",
        "Host": "httpbin.org",
        "User-Agent": "Kotlin-ktor-client",
        "X-Amzn-Trace-Id": "Root=1-6748e68e-000000000000000000000000"
    },
    "origin": "127.0.0.1",
    "data": ""
}"""
}

// 生成随机文件名并保存数据
fun main() = runBlocking {
    try {
        val result = fetchNetworkData()
        println("Received data (first 100 chars): ${result.take(100)}...")
        
        // 生成随机文件名
        val randomFileName = "RandomFile_${(10000..99999).random()}.kt"
        
        // 将结果保存到随机命名的.kt文件中
        val fileContent = """
            // Generated file with network response
            fun getNetworkResult(): String {
                return ${'"'}${'"'}${'"'}
                $result
                ${'"'}${'"'}${'"'}
            }
            
            fun main() {
                println("Network result: ${'$'}{getNetworkResult().take(100)}...")
            }
        """.trimIndent()
        
        java.io.File(randomFileName).writeText(fileContent)
        println("Data saved to $randomFileName")
        
        // 验证文件内容
        println("Generated file content:")
        println(fileContent)
    } catch (e: Exception) {
        println("Error: ${e.message}")
    }
}