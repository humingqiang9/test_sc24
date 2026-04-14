#include <iostream>
#include <string>
#include <fstream>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的辅助函数
std::string generateRandomFilename() {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999);
    
    return "swap_" + std::to_string(dis(gen)) + ".cpp";
}

int main() {
    // 示例：交换不同类型的变量
    int x = 10, y = 20;
    double a = 3.14, b = 2.71;
    std::string s1 = "Hello", s2 = "World";
    
    std::cout << "交换前:" << std::endl;
    std::cout << "x = " << x << ", y = " << y << std::endl;
    std::cout << "a = " << a << ", b = " << b << std::endl;
    std::cout << "s1 = " << s1 << ", s2 = " << s2 << std::endl;
    
    // 调用模板函数交换值
    swapValues(x, y);
    swapValues(a, b);
    swapValues(s1, s2);
    
    std::cout << "\n交换后:" << std::endl;
    std::cout << "x = " << x << ", y = " << y << std::endl;
    std::cout << "a = " << a << ", b = " << b << std::endl;
    std::cout << "s1 = " << s1 << ", s2 = " << s2 << std::endl;
    
    // 将代码保存到随机命名的文件
    std::string filename = generateRandomFilename();
    std::ofstream outFile(filename);
    
    if (outFile.is_open()) {
        outFile << "#include <iostream>\n";
        outFile << "#include <utility>\n\n";
        outFile << "// 模板函数：交换两个变量的值\n";
        outFile << "template<typename T>\n";
        outFile << "void swapValues(T& a, T& b) {\n";
        outFile << "    T temp = a;\n";
        outFile << "    a = b;\n";
        outFile << "    b = temp;\n";
        outFile << "}\n\n";
        outFile << "int main() {\n";
        outFile << "    int x = 10, y = 20;\n";
        outFile << "    std::cout << \"Before: x = \" << x << \", y = \" << y << std::endl;\n";
        outFile << "    swapValues(x, y);\n";
        outFile << "    std::cout << \"After: x = \" << x << \", y = \" << y << std::endl;\n";
        outFile << "    return 0;\n";
        outFile << "}\n";
        
        outFile.close();
        std::cout << "\n代码已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件!" << std::endl;
        return 1;
    }
    
    return 0;
}
