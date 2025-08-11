cmake_minimum_required(VERSION 3.16)
project(minic LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find Flex & Bison
find_package(FLEX REQUIRED)
find_package(BISON REQUIRED)

# Generate parser and lexer sources
BISON_TARGET(Parser src/parser.y ${CMAKE_CURRENT_BINARY_DIR}/parser.cpp
             DEFINES_FILE ${CMAKE_CURRENT_BINARY_DIR}/parser.hpp
             COMPILE_FLAGS "-Wcounterexamples")
FLEX_TARGET(Lexer  src/lexer.l  ${CMAKE_CURRENT_BINARY_DIR}/lexer.cpp)
ADD_FLEX_BISON_DEPENDENCY(Lexer Parser)

add_executable(minic
    src/main.cpp
    ${BISON_Parser_OUTPUTS}
    ${FLEX_Lexer_OUTPUTS}
)

target_include_directories(minic PRIVATE ${CMAKE_CURRENT_BINARY_DIR} include)
if(MSVC)
  target_compile_options(minic PRIVATE /W4)
else()
  target_compile_options(minic PRIVATE -Wall -Wextra -Wpedantic)
endif()
