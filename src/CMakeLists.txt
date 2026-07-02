cmake_minimum_required(VERSION 4.3)

# FIND_PACKAGE(HELLO REQUIRED)：
#  - 经顶层 CMAKE_MODULE_PATH 找到并加载 cmake/FindHELLO.cmake
#  - REQUIRED → 没找到直接 FATAL_ERROR，无需手写 IF/ELSE 判断
find_package(HELLO REQUIRED)

add_executable(hello main.c)

# 现代：链接 imported target HELLO::HELLO。
# 它的 INTERFACE_INCLUDE_DIRECTORIES 会自动带过头文件目录，
# 故无需 include_directories(${HELLO_INCLUDE_DIR})。
target_link_libraries(hello PRIVATE HELLO::HELLO)

#见 c/p02-CMakeLists.txt_tutorial/p13.模块的使用和自定义模块.md