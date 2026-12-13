# Included by the RLZ_NATIVE branch. The host supplies the f3mem shim.
# (RLZ_NATIVE=OFF builds the interpreter-only fallback without Taitof3Decomp.)
find_package(Python3 REQUIRED COMPONENTS Interpreter)

get_filename_component(_rlz_root "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)
# Taitof3Decomp is a separate repository and is not part of this project's source: point RLZ_DECOMP_DIR at your own
# checkout (default: the submodule at external/Taitof3Decomp). Nothing ROM-derived is stored here or shipped.
set(RLZ_DECOMP_DIR "${_rlz_root}/external/Taitof3Decomp" CACHE PATH "Taitof3Decomp checkout used by RLZ_NATIVE")
set(_rlz_decomp_url "https://github.com/DanimanX/Taitof3Decomp.git")

# Fetch the decompilation when the checkout is empty. Three cases: a normal clone with the submodule registered,
# a clone where it was skipped (git clone --no-recurse-submodules or an archive download), and a checkout that has
# no submodule link at all. Each falls through to the next rather than failing configuration.
if(NOT EXISTS "${RLZ_DECOMP_DIR}/gunlock/src/gl_auto.h" AND "${RLZ_DECOMP_DIR}" STREQUAL "${_rlz_root}/external/Taitof3Decomp")
  find_package(Git QUIET)
  if(GIT_FOUND)
    message(STATUS "Fetching the Taitof3Decomp submodule")
    execute_process(COMMAND "${GIT_EXECUTABLE}" submodule update --init external/Taitof3Decomp
                    WORKING_DIRECTORY "${_rlz_root}" OUTPUT_QUIET ERROR_QUIET)
    if(NOT EXISTS "${RLZ_DECOMP_DIR}/gunlock/src/gl_auto.h")
      message(STATUS "Submodule unavailable; cloning Taitof3Decomp into external/Taitof3Decomp")
      execute_process(COMMAND "${GIT_EXECUTABLE}" clone --depth 1 "${_rlz_decomp_url}" "${RLZ_DECOMP_DIR}"
                      WORKING_DIRECTORY "${_rlz_root}" OUTPUT_QUIET ERROR_QUIET)
    endif()
  endif()
endif()
if(NOT EXISTS "${RLZ_DECOMP_DIR}/gunlock/src/gl_auto.h")
  message(FATAL_ERROR "RLZ_NATIVE=ON needs a Taitof3Decomp checkout with the gunlock decompilation: "
                      "set -DRLZ_DECOMP_DIR=<path> (or run tools/build_native.sh). Not found: ${RLZ_DECOMP_DIR}")
endif()
set(_rlz_decomp "${RLZ_DECOMP_DIR}")
set(_rlz_generator "${_rlz_root}/tools/gen_native_table.py")
set(_rlz_table "${CMAKE_CURRENT_BINARY_DIR}/generated/rlz_native_table.c")

# The game's translated routines. gunlock/tests/fn_auto.inc and
# gunlock/work/functions.tsv are verification metadata, not sources.
file(GLOB _rlz_sources CONFIGURE_DEPENDS "${_rlz_decomp}/gunlock/src/*.c")
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
  "${_rlz_generator}"
  "${_rlz_decomp}/gunlock/src/gl_auto.h"
  "${_rlz_decomp}/gunlock/work/functions.tsv"
  ${_rlz_sources})

execute_process(
  COMMAND "${Python3_EXECUTABLE}" "${_rlz_generator}" "${_rlz_decomp}" "${_rlz_table}"
  COMMAND_ERROR_IS_FATAL ANY)

add_library(rlznative STATIC "${_rlz_table}" ${_rlz_sources})
target_compile_features(rlznative PRIVATE c_std_11)
target_compile_options(rlznative PRIVATE -w)
target_include_directories(rlznative
  PUBLIC "${_rlz_root}/src/native" "${_rlz_decomp}/src/common"
  PRIVATE "${_rlz_decomp}")
