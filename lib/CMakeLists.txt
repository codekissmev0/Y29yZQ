cmake_minimum_required(VERSION 4.3)
project(hello_lib LANGUAGES C)

# 本示例聚焦 find_package，故只建一个最简【静态库】作为「被查找的依赖」。
# 库构建的完整教学（SHARED/STATIC/OUTPUT_NAME/MSVC 冲突处理）见上一个 commit 6307cef 的 lib/。
add_library(hello STATIC hello.c)

# 默认安装前缀：装到上一级 core/_install（FindHELLO.cmake 去那里找）。
# 用 CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT 判断，仅当用户没指定 -DCMAKE_INSTALL_PREFIX 时才改默认。
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
    set(CMAKE_INSTALL_PREFIX "${CMAKE_CURRENT_SOURCE_DIR}/../_install" CACHE PATH "Install prefix" FORCE)
endif()

# ARCHIVE = 静态库 → _install/lib/libhello.a
install(TARGETS hello ARCHIVE DESTINATION lib)
# 头文件 → _install/include/hello/hello.h（配合 main.c 的 #include <hello.h>）
install(FILES hello.h DESTINATION include/hello)
