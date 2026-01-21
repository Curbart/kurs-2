cmake_minimum_required(VERSION 3.10)
project(CalculatorProject)

# Вказуємо стандарт C++
set(CMAKE_CXX_STANDARD 17)

# 1. Створюємо статичну бібліотеку з файлу calculator.cpp
add_library(calculator STATIC calculator.cpp)

# 2. Створюємо виконуваний файл з main.cpp
add_executable(app main.cpp)

# 3. Лінкуємо (з'єднуємо) нашу бібліотеку з програмою
target_link_libraries(app calculator)