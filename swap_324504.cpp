#include <iostream>
#include <utility>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

int main() {
    int x = 10, y = 20;
    std::cout << "Before: x = " << x << ", y = " << y << std::endl;
    swapValues(x, y);
    std::cout << "After: x = " << x << ", y = " << y << std::endl;
    return 0;
}
