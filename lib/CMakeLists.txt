cmake_minimum_required(VERSION 4.3)

set(LIBHELLO_SRC hello.c)

SET(LIBRARY_OUTPUT_PATH ${PROJECT_BINARY_DIR}/dist)

ADD_LIBRARY(hello SHARED ${LIBHELLO_SRC})
# 你不需要写全libhello.so，只需要填写hello即可，cmake系统会自动为你生成 libhello.X(windows下是hello.dll)

ADD_LIBRARY(hello_static STATIC ${LIBHELLO_SRC})