# 使用Kotlin协程发起网络请求并保存到随机命名的.kt文件

## 项目结构
```
kotlin-coroutine-network/
├── build.gradle.kts
├── gradle.properties
├── settings.gradle.kts
├── src/main/kotlin/Main.kt
└── README.md
```

## 代码说明

### build.gradle.kts
```kotlin
plugins {
    kotlin("jvm") version "1.8.0"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    implementation("io.ktor:ktor-client-core:2.3.0")
    implementation("io.ktor:ktor-client-cio:2.3.0")
    implementation("io.ktor:ktor-client-content-negotiation:2.3.0")
    implementation("io.ktor:ktor-serialization-kotlinx-json:2.3.0")
    implementation("ch.qos.logback:logback-classic:1.4.7")
}

application {
    mainClass.set("MainKt")
}
```

### Main.kt
```kotlin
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
```

## 功能说明

1. 使用Ktor客户端库发起HTTP请求
2. 使用Kotlin协程处理异步网络请求
3. 生成随机文件名（格式为"Response_" + 10个随机字符）
4. 将网络响应内容保存到随机命名的.kt文件中

## 运行方法

在项目目录下执行：
```bash
./gradlew run
```

## 示例输出

程序会创建类似以下名称的文件：
- Response_aB3kL9mN2p.kt
- Response_X7yQ4rT8vZ.kt

文件内容将包含网络请求的响应数据。

## 依赖说明

- `kotlinx-coroutines-core`: 提供协程功能
- `ktor-client-*`: 提供HTTP客户端功能
- `logback-classic`: 提供日志功能