cmake_minimum_required(VERSION 4.3)

#region ===== DEMO BEFORE project(): CMAKE_* 启动即有，PROJECT_* 此刻应为空 =====
message("==================== [调用 project() 之前] ====================")
message("CMAKE_SOURCE_DIR   = ${CMAKE_SOURCE_DIR}")
message("PROJECT_SOURCE_DIR = [${PROJECT_SOURCE_DIR}]")
message("(PROJECT_SOURCE_DIR 此刻应为空 = 未定义)")
file(WRITE "${CMAKE_SOURCE_DIR}/_before_project.txt"
  "[调用 project() 之前]\n"
  "CMAKE_SOURCE_DIR   = ${CMAKE_SOURCE_DIR}\n"
  "PROJECT_SOURCE_DIR = [${PROJECT_SOURCE_DIR}]\n"
)
#endregion ===== END =====

project(hellolib)

#region ===== DEMO BEGIN: 打印 6 个目录变量 =====
set(_DEMO_OUT "${CMAKE_SOURCE_DIR}/_var_demo.txt")
message("==================== [顶层 CMakeLists.txt] ====================")
message("CMAKE_SOURCE_DIR     = ${CMAKE_SOURCE_DIR}")
message("PROJECT_SOURCE_DIR   = ${PROJECT_SOURCE_DIR}")
message("hellolib_SOURCE_DIR  = ${hellolib_SOURCE_DIR}")
message("CMAKE_BINARY_DIR     = ${CMAKE_BINARY_DIR}")
message("PROJECT_BINARY_DIR   = ${PROJECT_BINARY_DIR}")
message("hellolib_BINARY_DIR  = ${hellolib_BINARY_DIR}")
file(WRITE  "${_DEMO_OUT}" "===== [顶层 CMakeLists.txt] =====\n")
file(APPEND "${_DEMO_OUT}" "CMAKE_SOURCE_DIR     = ${CMAKE_SOURCE_DIR}\n")
file(APPEND "${_DEMO_OUT}" "PROJECT_SOURCE_DIR   = ${PROJECT_SOURCE_DIR}\n")
file(APPEND "${_DEMO_OUT}" "hellolib_SOURCE_DIR  = ${hellolib_SOURCE_DIR}\n")
file(APPEND "${_DEMO_OUT}" "CMAKE_BINARY_DIR     = ${CMAKE_BINARY_DIR}\n")
file(APPEND "${_DEMO_OUT}" "PROJECT_BINARY_DIR   = ${PROJECT_BINARY_DIR}\n")
file(APPEND "${_DEMO_OUT}" "hellolib_BINARY_DIR  = ${hellolib_BINARY_DIR}\n\n")
#endregion ===== DEMO END =====

add_subdirectory(lib)
add_subdirectory(use_lib)
