cmake_minimum_required(VERSION 3.14) 
project(STM32-v7M LANGUAGES C) 

# Clone Dependences
include(FetchContent) 

set(THIRD_PARTY
    cmsis|main|https://github.com/ARM-software/CMSIS_6.git
	cmsis-device|master|https://github.com/STMicroelectronics/cmsis-device-f0.git
	stm-hal|master|https://github.com/STMicroelectronics/stm32f0xx-hal-driver.git
	freertos|main|https://github.com/FreeRTOS/FreeRTOS-Kernel.git
)

foreach(entry IN LISTS THIRD_PARTY) 
    string(REPLACE "|" ";" fields "${entry}") 
    list(GET fields 0 name)
    list(GET fields 1 tag) 
    list(GET fields 2 url) 

    FetchContent_Declare( 
        ${name} GIT_REPOSITORY ${url} 
        GIT_TAG ${tag}
        GIT_SHALLOW ON
        SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/third_party/${name}
    ) 

    FetchContent_Populate(${name})
endforeach()

