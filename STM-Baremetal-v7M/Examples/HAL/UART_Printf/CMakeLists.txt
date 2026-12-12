if(NOT DEFINED TARGET)
    message(FATAL_ERROR "TARGET is not defined")
endif()

target_sources(${TARGET} PRIVATE
    main.c
    msp.c
    it.c
     "${CMAKE_SOURCE_DIR}/third_party/stm-hal/Src/stm32h7xx_hal_uart.c"
)

target_include_directories(${TARGET} PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}"
)