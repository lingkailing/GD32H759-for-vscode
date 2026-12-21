cmake_minimum_required(VERSION 3.20)

# set(source_dir 
#     "${CMAKE_CURRENT_SOURCE_DIR}/Firmware/
#     GD32H73x_75x_standard_peripheral/Source")

aux_source_directory(
    "${CMAKE_CURRENT_SOURCE_DIR}/GD32H73x_75x_standard_peripheral/Source"
    Libraries_dir)
# ADD_COMPILE_DEFINITIONS(GD32H73X_75X)

# message(STATUS "Libraries is ${Libraries_dir}")
add_library(GD32_H759_Library OBJECT ${Libraries_dir}
    "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS/GD/GD32H73x_75x/Source/GCC/newlib/syscalls.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS/GD/GD32H73x_75x/Source/system_gd32h73x_75x.c"
    
    "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS/GD/GD32H73x_75x/Source/GCC/startup_gd32h73x_75x.S"
    )

target_include_directories(GD32_H759_Library PUBLIC 
    "${CMAKE_CURRENT_SOURCE_DIR}/GD32H73x_75x_standard_peripheral/Include"
    "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS"
    "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS/GD/GD32H73x_75x/Include"
    "${CMAKE_SOURCE_DIR}/user/inc"
  )