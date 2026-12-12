include_guard(GLOBAL)

function(create_debug_script target_name)
    find_program(OPENOCD openocd REQUIRED)
    find_program(ARM_GDB NAMES gdb-multiarch arm-none-eabi-gdb REQUIRED)

    set(OPENOCD_BOARD ${CMAKE_SOURCE_DIR}/openocd.cfg)

    file(GENERATE
        OUTPUT "${CMAKE_BINARY_DIR}/debug_${target_name}.sh"
        CONTENT "
#!/usr/bin/env sh
set -eu
exec \"${ARM_GDB}\" \\
  -ex 'target extended-remote | ${OPENOCD} -c \"gdb_port pipe; log_output ${CMAKE_BINARY_DIR}/openocd_${target_name}.log\" -f ${OPENOCD_BOARD}' \\
  -ex 'load' \\
  \"$<TARGET_FILE:${target_name}>\"
"
    )

endfunction()