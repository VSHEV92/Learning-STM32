include_guard(GLOBAL)
include(FetchContent)

function(fetch_third_party)
    foreach(entry IN LISTS ARGN)
        string(REPLACE "|" ";" fields "${entry}")
        list(GET fields 0 name)
        list(GET fields 1 tag)
        list(GET fields 2 url)

        FetchContent_Declare(
            "${name}"
            GIT_REPOSITORY "${url}"
            GIT_TAG "${tag}"
            GIT_SHALLOW TRUE
            SOURCE_DIR "${CMAKE_SOURCE_DIR}/third_party/${name}"
        )
        FetchContent_MakeAvailable("${name}")
    endforeach()
endfunction()