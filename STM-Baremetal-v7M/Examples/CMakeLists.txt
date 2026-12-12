cmake_minimum_required(VERSION 4.2) 

if(NOT DEFINED EXAMPLE)
    message(FATAL_ERROR "EXAMPLE is not defined")
endif()

# Toolchain
set(CMAKE_TOOLCHAIN_FILE 
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/toolchain.cmake"
)

# Dependences
set(THIRD_PARTY
    "cmsis|main|https://github.com/ARM-software/CMSIS_6.git"
    "cmsis-device|master|https://github.com/STMicroelectronics/cmsis-device-h7.git"
    "stm-hal|master|https://github.com/STMicroelectronics/stm32h7xx-hal-driver.git"
)

set(TARGET firmware)



project(STM32-NUCLEO-H755ZI LANGUAGES C ASM) 


add_executable(${TARGET} "")
add_subdirectory(${EXAMPLE})


include(cmake/third_party.cmake)
fetch_third_party(${THIRD_PARTY})

include(cmake/config.cmake)
configure_target(${TARGET})

include(cmake/flash.cmake)
add_flash_target(${TARGET})

include(cmake/monitor.cmake)
add_monitor_target("/dev/ttyACM0" 9600)

include(cmake/debug.cmake)
create_debug_script(${TARGET})
