#include <iostream>
#include <vector>
#include <algorithm>
#include <random>

int main() {
    // Создаем массив для примера
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 8, 4, 6};
    
    // Находим максимальное значение в массиве
    int max_value = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Максимальное число в массиве: " << max_value << std::endl;
    
    // Также создадим массив с случайными значениями
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1, 100);
    
    std::vector<int> random_arr(10);
    for (int &num : random_arr) {
        num = dis(gen);
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    int random_max = *std::max_element(random_arr.begin(), random_arr.end());
    std::cout << "Максимальное число в случайном массиве: " << random_max << std::endl;
    
    return 0;
}