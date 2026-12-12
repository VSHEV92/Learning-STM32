include_guard(GLOBAL)

function(configure_target target_name)
    target_sources("${target_name}" PRIVATE
        "${CMAKE_SOURCE_DIR}/third_party/cmsis-device/Source/Templates/gcc/startup_stm32h755xx.s"
        "${CMAKE_SOURCE_DIR}/third_party/cmsis-device/Source/Templates/system_stm32h7xx.c"
        "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Src/stm32h7xx_hal.c"
        "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Src/stm32h7xx_hal_cortex.c"
        "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Src/stm32h7xx_hal_rcc.c"
        "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Src/stm32h7xx_hal_rcc_ex.c"
        "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Src/stm32h7xx_hal_gpio.c"
        "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Src/stm32h7xx_hal_dma.c"
    )

    target_include_directories("${target_name}" PRIVATE
        "${CMAKE_SOURCE_DIR}"
        "${CMAKE_SOURCE_DIR}/third_party/cmsis/CMSIS/Core/Include"
        "${CMAKE_SOURCE_DIR}/third_party/cmsis-device/Include"
        "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Inc"
    )

    target_compile_definitions("${target_name}" PRIVATE
        STM32H755xx
        CORE_CM7
        USE_HAL_DRIVER
    )

    set(MCU_FLAGS
        -mcpu=cortex-m7
        -mthumb
        -mfloat-abi=hard
        -mfpu=fpv4-sp-d16
    )

    target_compile_options("${target_name}" PRIVATE
        ${MCU_FLAGS}
        -ffunction-sections
        -fdata-sections
        -Wall
        -Werror
        $<$<CONFIG:Debug>:-Og -g3>
        $<$<CONFIG:Release>:-Os>
    )

    target_link_options("${target_name}" PRIVATE
        ${MCU_FLAGS}
        "-T${CMAKE_SOURCE_DIR}/third_party/cmsis-device/Source/Templates/gcc/linker/stm32h755xx_flash_CM7.ld"
        --specs=nano.specs
        --specs=nosys.specs
        -Wl,--gc-sections
        "-Wl,-Map=${CMAKE_BINARY_DIR}/${target_name}.map"
    )
endfunction()