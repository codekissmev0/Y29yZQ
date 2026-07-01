cmake_minimum_required(VERSION 4.3)

#允许动态库路径使用相对路径
#https://cmake.org/cmake/help/v3.0/policy/CMP0015.html
#cmake_policy(SET CMP0015 NEW)

#添加非标准的头文件搜索路径
INCLUDE_DIRECTORIES("../_install/include") #这里会影响你在 use_lib/main.c  #include < 时指定的路径
#添加非标准的库文件搜索路径
LINK_DIRECTORIES("../_install/lib")

ADD_EXECUTABLE(main main.c)

#链接动态库
#为main可执行文件 连接 动态库libhello.dll
TARGET_LINK_LIBRARIES(main hello)
#也可以写成
#TARGET_LINK_LIBRARIES(main libhello123.dll)
#这里的hello指的是我们上一节构建的共享库libhello.so

#Windows 下链接路径和运行时 dll 搜索路径是两套独立的东西:
#main.exe 运行时只会去"自己所在目录"或 PATH 里找 libhello.dll,
#所以 build 后把 hello 目标生成的 dll 自动拷到 main.exe 旁边,
#否则启动即崩(exit -1073741515 / 0xC0000135 STATUS_DLL_NOT_FOUND)。
add_custom_command(TARGET main POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
        $<TARGET_FILE:hello>     #源: libhello.dll (hello 目标的实际产物, 自动解析路径)
        $<TARGET_FILE_DIR:main>) #目: main.exe 所在目录



#链接静态库
#TARGET_LINK_LIBRARIES(main hello_static)