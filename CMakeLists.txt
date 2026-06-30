cmake_minimum_required(VERSION 4.3)
#↑注意：CMAKE_MINIMUM_REQUIRED 命令是可选的，我们可以不写（但是会有警告信息），在有些情况下，如果 CMakeLists.txt 文件中使用了一些高版本 cmake 特有的一些命令的时候，就需要加上这样一行，提醒用户升级到该版本之后再执行 cmake。

get_filename_component(ProjectId ${CMAKE_CURRENT_SOURCE_DIR} NAME)
string(REPLACE " " "_" ProjectId ${ProjectId})
project(${ProjectId} C)

set(CMAKE_C_STANDARD 23)
message(STATUS "112233")

file(GLOB_RECURSE files CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/*.c")
list(FILTER files EXCLUDE REGEX "/cmake-build-")
message(STATUS "files:${files}")
foreach(file ${files})
    get_filename_component(name ${file} NAME)
    file(RELATIVE_PATH rp ${CMAKE_CURRENT_SOURCE_DIR} ${file})
    get_filename_component(rp ${rp} DIRECTORY)
    message(STATUS "file: ${file}")
    message(STATUS "name: ${name}")
    message(STATUS "rp: ${rp}")

    if(rp)
        string(REPLACE "/" "_" rp ${rp})
        set(target "${rp}_${name}")
    else()
        set(target "${name}")
    endif()
        message(STATUS "target: ${target}")
    add_executable(${target} ${file})
endforeach()

#[[ 会将CMakeLists.txt所处文件目录下的所有**/*.c文件加入为可执行文件
生成的可执行文件的名字规则如下:
假如项目根目录下有一文件 a/b/c/d.c, 则生成的文件名为a_b_c_d.c]]
