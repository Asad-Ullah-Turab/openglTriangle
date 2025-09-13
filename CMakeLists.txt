cmake_minimum_required(VERSION 3.16)
project(Triangle LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# GLFW 
add_library(glfw STATIC IMPORTED)
set_target_properties(glfw PROPERTIES
    IMPORTED_LOCATION ${CMAKE_SOURCE_DIR}/vendor/glfw/lib/libglfw3.a
    INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_SOURCE_DIR}/vendor/glfw/include
)

# GLAD
add_library(glad ${CMAKE_SOURCE_DIR}/vendor/glad/src/glad.c)
target_include_directories(glad PUBLIC ${CMAKE_SOURCE_DIR}/vendor/glad/include)

# Gather all cpp files
file(GLOB_RECURSE SOURCES src/*.cpp)

# Executable
add_executable(Triangle ${SOURCES})

# Includes
target_include_directories(Triangle PRIVATE include)

# Link libraries
target_link_libraries(Triangle PRIVATE glfw glad GL)
