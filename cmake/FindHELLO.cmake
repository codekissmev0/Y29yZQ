#[=======================================================================[.rst:
FindHELLO
--------

查找本教程自带的 ``hello`` 静态库（由 ``lib/`` 子项目安装到 ``_install``）。
这是按 cmake-developer(7)《A Sample Find Module》现代写法实现的示范模块。

Result Variables
^^^^^^^^^^^^^^^^

``HELLO_FOUND``
  是否找到 hello 库（由 find_package_handle_standard_args 自动设置）。
``HELLO_INCLUDE_DIRS``
  使用 hello 需要的头文件目录（非 cache，供 client code 用）。
``HELLO_LIBRARIES``
  需要链接的库（非 cache，供 client code 用）。

Cache Variables
^^^^^^^^^^^^^^^

``HELLO_INCLUDE_DIR``
  含 ``hello.h`` 的目录（``find_path`` 的结果变量，可在 cmake-gui 手动改）。
``HELLO_LIBRARY``
  hello 库路径（``find_library`` 的结果变量）。

Imported Targets
^^^^^^^^^^^^^^^^

``HELLO::HELLO``
  hello 库的 imported target，携带头文件目录；推荐用法：
  ``target_link_libraries(main PRIVATE HELLO::HELLO)``。
#]=======================================================================]

# 安装前缀：默认本项目源码根下的 _install（lib 子项目装到这里），可用 -DHELLO_ROOT=... 覆盖。
if(NOT HELLO_ROOT)
    set(HELLO_ROOT "${PROJECT_SOURCE_DIR}/_install")
endif()

# 1) 找头文件 / 库 —— 结果存进【单数】cache 变量 HELLO_INCLUDE_DIR / HELLO_LIBRARY。
#    NAMES 用 hello（CMake 自动补 lib 前缀 + .a 后缀，匹配 libhello.a）。
#    绝对 PATHS 天然绕开 CMP0015 相对路径歧义。
find_path(HELLO_INCLUDE_DIR
    NAMES hello.h
    PATHS "${HELLO_ROOT}/include/hello"
    NO_DEFAULT_PATH
)
find_library(HELLO_LIBRARY
    NAMES hello
    PATHS "${HELLO_ROOT}/lib"
    NO_DEFAULT_PATH
)

# 2) 统一处理「是否找到 / REQUIRED 报错 / QUIETLY 静默 / 版本」——替掉手写的
#    if(FOUND)/if(REQUIRED)/if(QUIETLY) 三段，自动设置 HELLO_FOUND，并在成功时打印
#    -- Found HELLO: <HELLO_LIBRARY 的值>
include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(HELLO
    REQUIRED_VARS HELLO_LIBRARY HELLO_INCLUDE_DIR
)

# 3) 现代：导出 imported target（推荐用法）。把头文件目录挂到 INTERFACE_INCLUDE_DIRECTORIES，
#    使用方 target_link_libraries(main PRIVATE HELLO::HELLO) 即可，无需再单独 include_directories。
#    UNKNOWN 类型让 CMake 按文件自动判定静/动态。
if(HELLO_FOUND AND NOT TARGET HELLO::HELLO)
    add_library(HELLO::HELLO UNKNOWN IMPORTED)
    set_target_properties(HELLO::HELLO PROPERTIES
        IMPORTED_LOCATION "${HELLO_LIBRARY}"
        INTERFACE_INCLUDE_DIRECTORIES "${HELLO_INCLUDE_DIR}"
    )
endif()

# 4) 传统兼容：再暴露【复数】非 cache 变量，供老式 include_directories / link_libraries 写法。
if(HELLO_FOUND)
    set(HELLO_INCLUDE_DIRS "${HELLO_INCLUDE_DIR}")
    set(HELLO_LIBRARIES "${HELLO_LIBRARY}")
endif()

# 5) GUI 里把这两个 cache 变量折进 Advanced，避免淹没普通用户。
mark_as_advanced(HELLO_INCLUDE_DIR HELLO_LIBRARY)
