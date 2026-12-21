cmake_minimum_required(VERSION 3.20)

project(gd32demo LANGUAGES ASM C)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS ON)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE "Debug")
endif()

message(STATUS "BUILD TYPE is ${CMAKE_BUILD_TYPE}")
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_definitions(-DGD32H73X_75X -DUSE_STDPERIPH_DRIVER) 

add_executable(${PROJECT_NAME})

# TARGET_COMPILE_DEFINITIONS(${PROJECT_NAME} PUBLIC GD32H73X_75X)

add_subdirectory(Firmware)

target_link_libraries(${PROJECT_NAME} GD32_H759_Library)

target_sources(${PROJECT_NAME} PRIVATE
    "${CMAKE_SOURCE_DIR}/user/src/main.c"
    "${CMAKE_SOURCE_DIR}/user/src/systick.c"
    "${CMAKE_SOURCE_DIR}/RTT/SEGGER_RTT.c"
    "${CMAKE_SOURCE_DIR}/RTT/SEGGER_RTT_printf.c"
    
)

target_include_directories(${PROJECT_NAME} PRIVATE
    "${CMAKE_SOURCE_DIR}/user/inc"
    "${CMAKE_SOURCE_DIR}/RTT/"
    
)

include(cmake/probe-rs.cmake)

add_probe_rs_targets(
    TARGET ${PROJECT_NAME}
)