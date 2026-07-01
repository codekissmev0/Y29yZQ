cmake_minimum_required(VERSION 4.3)

MESSAGE(STATUS ${PROJECT_BINARY_DIR})
#SET(LIBRARY_OUTPUT_PATH ${PROJECT_BINARY_DIR}/bin)
SET(EXECUTABLE_OUTPUT_PATH ${PROJECT_BINARY_DIR}/bin)
#↑和 add_subdirectory(src bin) 区别在于中间构建产物(CMakeFiles、cmake_install.cmake等不会放到bin目路下, 只有最终产物会)
#见 c/p02-CMakeLists.txt_tutorial/p05.EXECUTABLE_OUTPUT_PATH和LIBRARY_OUTPUT_PATH


add_subdirectory(src)
#add_subdirectory(src bin)
#add_subdirectory(src bin EXCLUDE_FROM_ALL)

#见 c/p02-CMakeLists.txt_tutorial/p04.多目录文件工程示例add_subdirectory.md