# 自定义 Find<Package>.cmake 模块：src/CMakeLists.txt 的 FIND_PACKAGE(HELLO) 会加载本文件。
# 三个职责：找头文件、找库、报告结果。

# 安装前缀：默认本项目源码根下的 _install（lib 子项目装到这里），可用 -DHELLO_ROOT=... 覆盖。
if(NOT HELLO_ROOT)
    set(HELLO_ROOT "${PROJECT_SOURCE_DIR}/_install")
endif()

# 找头文件：<prefix>/include/hello/hello.h  → main.c 用 #include <hello.h>
find_path(HELLO_INCLUDE_DIR NAMES hello.h PATHS "${HELLO_ROOT}/include/hello" NO_DEFAULT_PATH)

# 找库：<prefix>/lib/libhello.a（静态库）。NAMES 用 hello（CMake 自动补 lib 前缀 + .a 后缀），不是 hello_static。
find_library(HELLO_LIBRARY NAMES hello PATHS "${HELLO_ROOT}/lib" NO_DEFAULT_PATH)

# 用绝对 PATHS 天然绕开 CMP0015 相对路径歧义——原 ../../09.install_lib/... 相对路径才需要那条 policy。
if(HELLO_INCLUDE_DIR AND HELLO_LIBRARY)
    set(HELLO_FOUND TRUE)
endif()

if(HELLO_FOUND)
    if(NOT HELLO_FIND_QUIETLY)
        message(STATUS "Found Hello: ${HELLO_LIBRARY}")
    endif()
else()
    if(HELLO_FIND_REQUIRED)
        message(FATAL_ERROR "Could not find hello library (looked in ${HELLO_ROOT})")
    endif()
endif()
