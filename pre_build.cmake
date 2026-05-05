# catch2 pre_build.cmake — COCA framework integration
# Configures Catch2's upstream CMake options before add_subdirectory().

# wasm32-wasip1: disable POSIX signals (unavailable on WASI)
if(COCA_TARGET_PROFILE MATCHES "^wasm32-wasip")
    add_compile_definitions(CATCH_CONFIG_NO_POSIX_SIGNALS)
endif()

# Build as static library (header-only main is not practical for large projects)
set(CATCH_BUILD_STATIC_LIBRARY ON CACHE BOOL "" FORCE)

# Disable self-tests and examples — we only need the library
set(CATCH_BUILD_TESTING OFF CACHE BOOL "" FORCE)
set(CATCH_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(CATCH_BUILD_EXTRA_TESTS OFF CACHE BOOL "" FORCE)
set(CATCH_BUILD_FUZZERS OFF CACHE BOOL "" FORCE)

# Disable install targets — COCA manages artifact layout.
set(CATCH_INSTALL_DOCS OFF CACHE BOOL "" FORCE)
set(CATCH_INSTALL_EXTRAS OFF CACHE BOOL "" FORCE)
