if(NOT DEFINED TARGET)
    message(FATAL_ERROR "TARGET is not defined")
endif()

target_sources(${TARGET} PRIVATE
    main.c
    msp.c
    it.c
)

target_include_directories(${TARGET} PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}"
)