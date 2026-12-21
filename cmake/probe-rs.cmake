
# ============================================================
# ProbeRS.cmake
# Probe-rs flash and reset support
# ============================================================

include_guard(GLOBAL)

# ------------------------------------------------------------
# User configuration
# ------------------------------------------------------------

set(PROBE_RS_CHIP "GD32H759IM" CACHE STRING
    "Target MCU for probe-rs")

set(PROBE_RS_SPEED "16000" CACHE STRING
    "Debug probe speed (kHz)")
    
set(PROBE_RS_CHIP_DESCRIPTION_PATH "${CMAKE_SOURCE_DIR}/targets/GD32H7xx_Series.yaml" CACHE STRING
    "Probe target description path")

# ------------------------------------------------------------
# Find probe-rs
# ------------------------------------------------------------

find_program(PROBE_RS_EXECUTABLE NAMES probe-rs)

if(NOT PROBE_RS_EXECUTABLE)
    message(WARNING "probe-rs not found. Flash targets disabled.")
    return()
endif()

message(STATUS "probe-rs: ${PROBE_RS_EXECUTABLE}")
message(STATUS "Probe chip: ${PROBE_RS_CHIP}")
message(STATUS "Probe speed: ${PROBE_RS_SPEED} kHz")
message(STATUS "Probe target description path: ${PROBE_RS_CHIP_DESCRIPTION_PATH}")
# ------------------------------------------------------------
# Function: add_probe_rs_targets
#
# Usage:
# add_probe_rs_targets(
#     TARGET firmware_target
# )
# ------------------------------------------------------------

function(add_probe_rs_targets)

    cmake_parse_arguments(
        PROBE
        ""
        "TARGET"
        ""
        ${ARGN}
    )

    if(NOT PROBE_TARGET)
        message(FATAL_ERROR
            "add_probe_rs_targets: TARGET is required")
    endif()

    if(NOT TARGET ${PROBE_TARGET})
        message(FATAL_ERROR
            "Firmware target '${PROBE_TARGET}' does not exist")
    endif()

    # --------------------------------------------------------
    # Flash + Reset
    # --------------------------------------------------------

    add_custom_target(flash
        COMMAND "${PROBE_RS_EXECUTABLE}"
                download
                --chip "${PROBE_RS_CHIP}"
                --chip-description-path "${PROBE_RS_CHIP_DESCRIPTION_PATH}"
                --speed "${PROBE_RS_SPEED}"
                "$<TARGET_FILE:${PROBE_TARGET}>"

        COMMAND "${PROBE_RS_EXECUTABLE}"
                reset
                --chip "${PROBE_RS_CHIP}"
                --chip-description-path "${PROBE_RS_CHIP_DESCRIPTION_PATH}"

        DEPENDS ${PROBE_TARGET}

        COMMENT "Flashing ${PROBE_TARGET}..."
        USES_TERMINAL
        VERBATIM
    )

    # --------------------------------------------------------
    # Reset only
    # --------------------------------------------------------

    add_custom_target(reset
        COMMAND "${PROBE_RS_EXECUTABLE}"
                reset
                --chip "${PROBE_RS_CHIP}"
                --chip-description-path "${PROBE_RS_CHIP_DESCRIPTION_PATH}"

        COMMENT "Resetting ${PROBE_RS_CHIP}..."
        USES_TERMINAL
        VERBATIM
    )

endfunction()
