# 系统预定义 Find 模块示例：FindCURL。
# 与 src/（自定义 FindHELLO 模块）对照：这里无需自己写 FindXXX.cmake，
# 也无需 CMAKE_MODULE_PATH —— curl 的查找逻辑由 CMake 或 curl 自带提供。
#
# ── 本例的 curl 从哪来 ──
# 本机没有系统 libcurl-dev，所以用【同一套 CLion MinGW gcc】把 curl 源码编译成
# 静态库（Schannel 做 TLS，零外部依赖），装到本项目下的 _curl_install/，
# 保证与 hello 同源、ABI 兼容。
#
# ── 构建一次 curl（装到 _curl_install）──
#   git clone --depth 1 https://github.com/curl/curl.git ~/tmp/curl-src
#   cmake -S ~/tmp/curl-src -B ~/tmp/curl-build -G Ninja \
#         -DCMAKE_C_COMPILER=<CLion gcc> -DCMAKE_MAKE_PROGRAM=<ninja> \
#         -DCMAKE_INSTALL_PREFIX=$PWD/_curl_install -DCMAKE_BUILD_TYPE=Release \
#         -DBUILD_SHARED_LIBS=OFF -DCURL_USE_SCHANNEL=ON -DCURL_USE_OPENSSL=OFF \
#         -DCURL_USE_LIBSSH2=OFF -DCURL_USE_LIBPSL=OFF -DCURL_DISABLE_LDAP=ON \
#         -DBUILD_TESTING=OFF -DBUILD_CURL_EXE=OFF
#   cmake --build ~/tmp/curl-build && cmake --install ~/tmp/curl-build
#
# ── 配置 core 时让 find_package 找到它 ──
#   cmake -B build -G Ninja -DCMAKE_C_COMPILER=<gcc> -DCMAKE_MAKE_PROGRAM=<ninja> \
#         -DCMAKE_PREFIX_PATH=$PWD/_curl_install -S .
#
# ── 知识点：FindCURL 模块内部会优先委托给 curl 的 config 包 ──
# find_package(CURL) 总是先加载 CMake 自带的 FindCURL.cmake（这就是「系统预定义 Find 模块」）。
# 而 FindCURL.cmake 内部【先】找 curl 自己的 config 包（CURLConfig.cmake）：找到就用它并 return，
# 找不到才退回它自己的 find_path/find_library 逻辑（经典 <name>_INCLUDE_DIR/<name>_LIBRARY 那套）。
# 我们源码装的 curl 自带 config 包（_curl_install/lib/cmake/CURL/CURLConfig.cmake），所以命中前者
# → 得到的 CURL::libcurl 带全了 Windows 系统库依赖（ws2_32/secur32/crypt32/...），
# 静态链接一次通过、零未定义符号。两条路最终都产出 CURL::libcurl，消费侧写法完全一样。
#
# 这里仍用可选守卫：找不到 curl 就跳过 curl_demo，不影响 hello。
find_package(CURL)
# find_package 分 Module模式 和 Config模式, 我们这里会走Config模式（先试 Module，找不到再退回 Config）
# find_package(Foo CONFIG)          # 强制只走 Config（NO_MODULE 同义）
#并且需要在CLion Debug的CMake options中添加下面这么一项配置项
#-DCMAKE_PREFIX_PATH=E:/doc/code/language/c-core_tutorial/core/_curl_install
#https://cmake.org/cmake/help/latest/command/find_package.html#search-modes

if(CURL_FOUND)
    add_executable(curl_demo main.c)
    # 现代：imported target CURL::libcurl，头文件目录随 target 自动传播。
    # 老式变量写法等价于：include_directories(${CURL_INCLUDE_DIR})
    #                       + target_link_libraries(curl_demo ${CURL_LIBRARIES})
    target_link_libraries(curl_demo PRIVATE CURL::libcurl)
else()
    message(STATUS "CURL not found —— 跳过 curl_demo（构建方法见本文件顶部注释）")
endif()