cmake_minimum_required(VERSION 4.3)

add_executable(hello main.c)

set(EXECUTABLE_OUTPUT_PATH ${PROJECT_BINARY_DIR}/bin)

install(TARGETS hello RUNTIME DESTINATION bin)
