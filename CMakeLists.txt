cmake_minimum_required(VERSION 3.10)
project(HelloProject)

set(CMAKE_CXX_STANDARD 17)

add_library(hello STATIC hello.cpp)

add_executable(main main.cpp)

target_link_libraries(main PRIVATE hello)
