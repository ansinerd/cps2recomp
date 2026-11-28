set(CMAKE_SYSTEM_NAME iOS)
set(CMAKE_SYSTEM_PROCESSOR arm64)

set(CMAKE_OSX_ARCHITECTURES arm64 CACHE STRING "")
set(CMAKE_OSX_DEPLOYMENT_TARGET 17.0 CACHE STRING "")

# Set these environment variables before configuring CMake:
# LLVM_DIR: directory containing clang.exe and ld64.lld.exe
# IOS_SDK: path to a compatible iPhoneOS.sdk

file(TO_CMAKE_PATH "$ENV{LLVM_DIR}" LLVM_DIR)
file(TO_CMAKE_PATH "$ENV{IOS_SDK}" IOS_SDK)

if(NOT EXISTS "${LLVM_DIR}/clang.exe")
    message(FATAL_ERROR "Set LLVM_DIR to your LLVM bin directory")
endif()

if(NOT EXISTS "${IOS_SDK}/SDKSettings.json")
    message(FATAL_ERROR "Set IOS_SDK to your iPhoneOS.sdk directory")
endif()

set(CMAKE_OSX_SYSROOT "${IOS_SDK}" CACHE PATH "")

set(CMAKE_C_COMPILER "${LLVM_DIR}/clang.exe")
set(CMAKE_CXX_COMPILER "${LLVM_DIR}/clang++.exe")
set(CMAKE_OBJC_COMPILER "${LLVM_DIR}/clang.exe")
set(CMAKE_OBJCXX_COMPILER "${LLVM_DIR}/clang++.exe")

set(CMAKE_C_COMPILER_TARGET arm64-apple-ios17.0)
set(CMAKE_CXX_COMPILER_TARGET arm64-apple-ios17.0)
set(CMAKE_OBJC_COMPILER_TARGET arm64-apple-ios17.0)
set(CMAKE_OBJCXX_COMPILER_TARGET arm64-apple-ios17.0)

set(CMAKE_AR "${LLVM_DIR}/llvm-ar.exe")
set(CMAKE_RANLIB "${LLVM_DIR}/llvm-ranlib.exe")
set(CMAKE_LINKER "${LLVM_DIR}/ld64.lld.exe")

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(CMAKE_EXE_LINKER_FLAGS_INIT "-fuse-ld=lld -Wl,-adhoc_codesign")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "-fuse-ld=lld")

set(CMAKE_FIND_ROOT_PATH "${IOS_SDK}")
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE BOTH)

# Darwin binary utilities
set(CMAKE_INSTALL_NAME_TOOL "${LLVM_DIR}/llvm-install-name-tool.exe" CACHE FILEPATH "" FORCE)
set(CMAKE_STRIP "${LLVM_DIR}/llvm-strip.exe" CACHE FILEPATH "" FORCE)
set(CMAKE_NM "${LLVM_DIR}/llvm-nm.exe" CACHE FILEPATH "" FORCE)
set(CMAKE_OBJCOPY "${LLVM_DIR}/llvm-objcopy.exe" CACHE FILEPATH "")


# Disable host C++ module discovery during iOS cross-compilation
set(CMAKE_CXX_SCAN_FOR_MODULES OFF CACHE BOOL "" FORCE)
set(CMAKE_CXX_MODULE_STD OFF CACHE BOOL "" FORCE)
