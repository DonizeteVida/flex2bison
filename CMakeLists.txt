cmake_minimum_required(VERSION 3.10.0)
project(flex2bison VERSION 0.1.0 LANGUAGES C)

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)

if(APPLE AND DEFINED ENV{HOMEBREW_PREFIX})
    list(PREPEND CMAKE_PREFIX_PATH "$ENV{HOMEBREW_PREFIX}/opt/flex")
    list(PREPEND CMAKE_PREFIX_PATH "$ENV{HOMEBREW_PREFIX}/opt/bison")
endif()

find_package(FLEX REQUIRED)
find_package(BISON REQUIRED)

add_executable(flex2bison main.c)
