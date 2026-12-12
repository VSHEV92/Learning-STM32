include_guard(GLOBAL)

function(add_debug_target target_name)
    find_program(OPENOCD openocd REQUIRED)
    find_program(ARM_GDB NAMES gdb-multiarch arm-none-eabi-gdb REQUIRED)

    set(OPENOCD_BOARD ${CMAKE_SOURCE_DIR}/openocd.cfg)
    
    add_custom_target(${target_name}_debug
        COMMAND "${ARM_GDB}"
            -ex "target extended-remote | ${OPENOCD} -c \"gdb_port pipe; log_output ${CMAKE_BINARY_DIR}/openocd.log\" -f ${OPENOCD_BOARD}"
            -ex "monitor reset halt"
            -ex "load"
            -ex "monitor reset halt"
            "$<TARGET_FILE:${target_name}>"
        DEPENDS "${target_name}"
        USES_TERMINAL
        VERBATIM
    )
endfunction()