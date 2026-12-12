include_guard(GLOBAL)

function(add_monitor_target dev baud)
    find_program(TERM pyserial-miniterm REQUIRED)

    set(OPENOCD_BOARD ${CMAKE_SOURCE_DIR}/openocd.cfg)

    add_custom_target(monitor
        COMMAND ${TERM} ${dev} ${baud}
        DEPENDS "${target_name}"
        USES_TERMINAL
    )
endfunction()