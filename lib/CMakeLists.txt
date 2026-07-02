cmake_minimum_required(VERSION 4.3)

#region ===== DEMO BEGIN: 子目录里再声明一个 project()，看变量如何变化 =====
project(sub_lib)
set(_DEMO_OUT "${CMAKE_SOURCE_DIR}/_var_demo.txt")
message("==================== [lib/CMakeLists.txt] (含自己的 project(sub_lib)) ====================")
message("CMAKE_SOURCE_DIR     = ${CMAKE_SOURCE_DIR}")
message("PROJECT_SOURCE_DIR   = ${PROJECT_SOURCE_DIR}")
message("hellolib_SOURCE_DIR  = ${hellolib_SOURCE_DIR}")
message("sub_lib_SOURCE_DIR   = ${sub_lib_SOURCE_DIR}")
message("CMAKE_BINARY_DIR     = ${CMAKE_BINARY_DIR}")
message("PROJECT_BINARY_DIR   = ${PROJECT_BINARY_DIR}")
message("hellolib_BINARY_DIR  = ${hellolib_BINARY_DIR}")
message("sub_lib_BINARY_DIR   = ${sub_lib_BINARY_DIR}")
file(APPEND "${_DEMO_OUT}" "===== [lib/CMakeLists.txt] (含 project(sub_lib)) =====\n")
file(APPEND "${_DEMO_OUT}" "CMAKE_SOURCE_DIR     = ${CMAKE_SOURCE_DIR}\n")
file(APPEND "${_DEMO_OUT}" "PROJECT_SOURCE_DIR   = ${PROJECT_SOURCE_DIR}\n")
file(APPEND "${_DEMO_OUT}" "hellolib_SOURCE_DIR  = ${hellolib_SOURCE_DIR}\n")
file(APPEND "${_DEMO_OUT}" "sub_lib_SOURCE_DIR   = ${sub_lib_SOURCE_DIR}\n")
file(APPEND "${_DEMO_OUT}" "CMAKE_BINARY_DIR     = ${CMAKE_BINARY_DIR}\n")
file(APPEND "${_DEMO_OUT}" "PROJECT_BINARY_DIR   = ${PROJECT_BINARY_DIR}\n")
file(APPEND "${_DEMO_OUT}" "hellolib_BINARY_DIR  = ${hellolib_BINARY_DIR}\n")
file(APPEND "${_DEMO_OUT}" "sub_lib_BINARY_DIR   = ${sub_lib_BINARY_DIR}\n")
#endregion ===== DEMO END =====

set(LIBHELLO_SRC hello.c)

SET(LIBRARY_OUTPUT_PATH ${PROJECT_BINARY_DIR}/dist)

ADD_LIBRARY(hello SHARED ${LIBHELLO_SRC})
# 你不需要写全libhello.so，只需要填写hello即可，cmake系统会自动为你生成 libhello.X(windows下是hello.dll)

ADD_LIBRARY(hello_static STATIC ${LIBHELLO_SRC})


#静态库hello_static重命名输出hello
SET_TARGET_PROPERTIES(hello_static PROPERTIES OUTPUT_NAME "hello")
#
#会报 ninja: error: build.ninja:150: multiple rules generate dist/hello.lib
#
# Windows/MSVC 下，动态库的「导入库」和静态库都叫 *.lib（均属 ARCHIVE 类别），
# 放在同一个 dist/ 会冲突（multiple rules generate dist/hello.lib）。
# 把静态库单独输出到 dist_static，让两者同名但不同目录。
#IF(WIN32)
IF(MSVC)
    SET_TARGET_PROPERTIES(hello_static PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/dist_static)
ENDIF()
#
# 默认你看不到动态库生成的那个hello.lib(windows专用导入库), 想要看到需要↓
# 一行开关让 CMake 全量导出(仅 MSVC,适合 C 接口):
# set_target_properties(hello PROPERTIES WINDOWS_EXPORT_ALL_SYMBOLS O
IF(MSVC)
    SET_TARGET_PROPERTIES(hello PROPERTIES WINDOWS_EXPORT_ALL_SYMBOLS ON)
    #or
    #set(CMAKE_WINDOWS_EXPORT_ALL_SYMBOLS 1)
ENDIF()

#GET_TARGET_PROPERTY(OUTPUT_VALUE hello_static OUTPUT_NAME)
#MESSAGE(STATUS "This is the hello_static OUTPUT_NAME:${OUTPUT_VALUE}")


INSTALL(TARGETS hello hello_static LIBRARY DESTINATION lib ARCHIVE DESTINATION lib RUNTIME DESTINATION lib)
#
#INSTALL(TARGETS ${PROJECT_BINARY_DIR}/dist/libhello.dll ${PROJECT_BINARY_DIR}/dist/libhello.a LIBRARY DESTINATION lib ARCHIVE DESTINATION lib) # ← 这样写是错误的用法 因为在make之前 这里就会对路径进行查找 而显然这个时候文件还没有生成
#
#另外还需要注意的是 Windows/MinGW 下动态库应该设置 RUNTIME DESTINATION 而不是 LIBRARY DESTINATION

INSTALL(FILES hello.h DESTINATION include/hello)