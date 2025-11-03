#include <iostream>
#include "rectangle.h"

int main() {
    // Create a rectangle with width 5 and height 3
    Rectangle rect(5.0, 3.0);
    
    std::cout << "Rectangle dimensions: " << rect.getWidth() << " x " << rect.getHeight() << std::endl;
    std::cout << "Area: " << rect.getArea() << std::endl;
    std::cout << "Perimeter: " << rect.getPerimeter() << std::endl;
    
    // Change dimensions
    rect.setWidth(10.0);
    rect.setHeight(7.0);
    
    std::cout << "\nAfter changing dimensions:" << std::endl;
    std::cout << "Rectangle dimensions: " << rect.getWidth() << " x " << rect.getHeight() << std::endl;
    std::cout << "Area: " << rect.getArea() << std::endl;
    std::cout << "Perimeter: " << rect.getPerimeter() << std::endl;
    
    return 0;
}