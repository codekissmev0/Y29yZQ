cmake_minimum_required(VERSION 4.3)

FIND_PACKAGE(HELLO) #会去调用 cmake/FindHELLO.cmake
IF(HELLO_FOUND) #来自FindHELLO.cmake
    ADD_EXECUTABLE(hello main.c)
    INCLUDE_DIRECTORIES(${HELLO_INCLUDE_DIR}) #来自FindHELLO.cmake
    TARGET_LINK_LIBRARIES(hello ${HELLO_LIBRARY}) #来自FindHELLO.cmake
ELSE(HELLO_FOUND)
    MESSAGE(FATAL_ERROR "hello library not found")
ENDIF(HELLO_FOUND)
