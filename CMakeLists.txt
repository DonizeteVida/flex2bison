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

if(FLEX_FOUND AND NOT TARGET FLEX::fl)
    add_library(FLEX::fl INTERFACE IMPORTED)
    set_target_properties(
        FLEX::fl
        PROPERTIES
            INTERFACE_INCLUDE_DIRECTORIES "${FLEX_INCLUDE_DIRS}"
            INTERFACE_LINK_LIBRARIES "${FLEX_LIBRARIES}"
    )
endif()

add_executable(flex2bison main.c)

function(simple_flex_target)
    flex_target(${ARGV0} ${ARGV0}.l ${CMAKE_CURRENT_BINARY_DIR}/${ARGV0}.yy.c)
    add_executable(${ARGV0} ${FLEX_${ARGV0}_OUTPUTS})
    target_link_libraries(${ARGV0} FLEX::fl)
endfunction()

simple_flex_target(fb1-1)
simple_flex_target(fb1-2)
simple_flex_target(fb1-3)
simple_flex_target(fb1-4)
