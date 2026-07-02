cmake_minimum_required(VERSION 4.3)

PROJECT(FINDHELLO)

SET(CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/cmake)

ADD_SUBDIRECTORY(src)

# CURL：使用 CMake【系统自带的】FindCURL 模块（对照 src/ 的自定义 FindHELLO）。
# 本机未装 libcurl 开发文件时，curl_demo 会自动跳过（见 curl_demo/CMakeLists.txt）。
ADD_SUBDIRECTORY(curl_demo)
