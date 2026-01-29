#include <iostream>
#include <random>
#include <string>
#include <sstream>
#include <fstream>

// 模板函数：交换两个变量的值
template <typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的辅助函数
std::string generateRandomFileName() {
    static const char characters[] = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, sizeof(characters) - 2);
    
    std::string fileName = "swap_";
    for (int i = 0; i < 8; i++) {
        fileName += characters[dis(gen)];
    }
    fileName += ".cpp";
    
    return fileName;
}

int main() {
    // 演示 swapValues 函数
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swapValues(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;
    
    // 交换字符串
    std::string s1 = "Hello", s2 = "World";
    std::cout << "交换前: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    swapValues(s1, s2);
    std::cout << "交换后: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    
    // 生成随机文件名并保存代码
    std::string fileName = generateRandomFileName();
    std::cout << "\n生成的随机文件名: " << fileName << std::endl;
    
    // 将模板函数代码写入文件
    std::ofstream file(fileName);
    if (file.is_open()) {
        file << "#include <iostream>\n\n";
        file << "// 模板函数：交换两个变量的值\n";
        file << "template <typename T>\n";
        file << "void swapValues(T& a, T& b) {\n";
        file << "    T temp = a;\n";
        file << "    a = b;\n";
        file << "    b = temp;\n";
        file << "}\n";
        file.close();
        std::cout << "代码已保存到文件: " << fileName << std::endl;
    } else {
        std::cerr << "无法创建文件!" << std::endl;
    }
    
    return 0;
}
