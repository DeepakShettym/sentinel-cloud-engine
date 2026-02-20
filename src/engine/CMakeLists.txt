cmake_minimum_required(VERSION 3.10)
project(SentinelEngine)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find threads package (pthread on Linux)
find_package(Threads REQUIRED)

add_executable(sentinel_engine main.cpp)
target_link_libraries(sentinel_engine PRIVATE Threads::Threads)
