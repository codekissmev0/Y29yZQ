cmake_minimum_required(VERSION 4.3)

project(hello)

add_subdirectory(src)

INSTALL(FILES COPYRIGHT README.md DESTINATION share/doc/cmake/04.install)

INSTALL(PROGRAMS runhello.sh DESTINATION bin)


#[[
安装doc中的hello.txt，这里有两种方式：
一是通过在doc目录建立 CMakeLists.txt并将doc目录通过ADD_SUBDIRECTORY加入工程来完成。
另一种方法 是直接在工程目录通过 INSTALL(DIRECTORY来完成)，
前者比较简单，各位可以根据兴趣自己完成，我们来尝试后者，顺便演示以下DIRECTORY的安装。
]]
INSTALL(DIRECTORY doc/ DESTINATION share/doc/cmake/04.install)

#见c/p02-CMakeLists.txt_tutorial/p06.install.md