# CPS2Recomp - Native iOS Port

Experimental native ARM64 iOS support for CPS2Recomp.

## First successful milestone

Street Fighter Alpha 3 has been successfully compiled
entirely on Windows and tested on a physical iPhone.

### Confirmed working

- Native Apple ARM64 executable
- Windows-to-iOS cross-compilation
- SDL3 graphics and input
- Automatic bundled ROM loading
- Landscape gameplay
- Touchscreen joystick and attack buttons
- Playable fighting gameplay

### Architecture

- Static Motorola 68000 and Z80 recompilation
- LLVM and LLD cross-compilation
- SDL3 iOS frontend
- iOS 17.0 minimum deployment target
- No JIT requirement expected

## Build prerequisites

- Windows
- LLVM with clang and ld64.lld
- CMake and Ninja
- Python
- MSYS2 UCRT64
- SDL3 built for iOS ARM64
- A compatible, lawfully obtained iPhoneOS SDK
- User-supplied compatible game ROMs

Set the LLVM_DIR and IOS_SDK environment variables
before configuring the Windows iOS CMake toolchain.

Windows LLVM may require a Darwin compiler-runtime
compatibility object for __isPlatformVersionAtLeast.

Complete reproducible build and packaging instructions
are under development.

## Roadmap

- [x] Native iOS gameplay
- [x] Touchscreen input
- [ ] True widescreen defaults
- [ ] HD rendering and pixel-art filters
- [ ] Customizable touch controls
- [ ] Safe-area aware mobile layout
- [ ] Application icon and launch screen
- [ ] Automated Windows-to-IPA builder
- [ ] Additional CPS games

## Game data

This repository does not distribute game ROMs,
ROM-derived generated source, Apple SDK files,
or packaged games.

Users must provide their own compatible game data.

## Credits

Original CPS2Recomp project by Tommy McLeroy
and its contributors.

https://github.com/tmcleroy/cps2recomp

Windows iOS toolchain work also benefited from
the NXNativeWindows project.

This is an unofficial community project and is
not affiliated with Capcom or Apple.

## License

The original project's GPL-3.0 license and copyright
notices are retained.
