include_guard(GLOBAL)

function(add_flash_target target_name)
    find_program(OPENOCD openocd REQUIRED)

    set(OPENOCD_BOARD ${CMAKE_SOURCE_DIR}/openocd.cfg)

    add_custom_target(${target_name}_flash
        COMMAND "${OPENOCD}"
            -f ${OPENOCD_BOARD}            
            -c "program $<TARGET_FILE:${target_name}> verify reset exit"
            ""
        DEPENDS "${target_name}"
    )
endfunction()