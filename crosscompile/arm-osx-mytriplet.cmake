# Derived from https://github.com/Nemirtingas/osxcross_vcpkg
set(VCPKG_TARGET_ARCHITECTURE arm64)
# Needed for vcpkg_configure_make to pass --host
set(VCPKG_OSX_ARCHITECTURES arm64)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE static)

set(VCPKG_BUILD_TYPE release)

set(VCPKG_CMAKE_SYSTEM_NAME Darwin)

set(ENV{OSXCROSS_HOST} "aarch64-apple-$ENV{OSXCROSS_TARGET}")

set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE /osxcross/target/toolchain.cmake)
# osxcross' toolchain doesn't set these, so autotools ports would get the host's GNU binutils
list(APPEND VCPKG_CMAKE_CONFIGURE_OPTIONS
    -DCMAKE_NM=/osxcross/target/bin/$ENV{OSXCROSS_HOST}-nm
    -DCMAKE_STRIP=/osxcross/target/bin/$ENV{OSXCROSS_HOST}-strip
    -DCMAKE_OBJDUMP=/osxcross/target/bin/$ENV{OSXCROSS_HOST}-objdump)

set(ENV{VCPKG_TOOLCHAIN} "/vcpkg/scripts/toolchains/osx.cmake")

set(VCPKG_C_FLAGS "-stdlib=libc++")
set(VCPKG_CXX_FLAGS "-stdlib=libc++")
