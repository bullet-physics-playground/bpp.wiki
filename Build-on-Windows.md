### MSYS2

MSYS2 is a collection of tools and libraries providing you with an easy-to-use environment for building, installing and running native Windows software.

![bpp-0.1.6-msys2-x86_64.png](pics/bpp-0.1.6-msys2-x86_64.png)

[Build on Windows with MSYS2](https://github.com/bullet-physics-playground/bpp/wiki/Build-on-Windows-with-MSYS2)

### Windows Subsystem for Linux (WSL)

For Windows 10 / 11, see: https://learn.microsoft.com/en-us/windows/wsl/install and https://ubuntu.com/desktop/wsl .

Install Ubuntu 24.04 and follow the build instructions at https://github.com/bullet-physics-playground/bpp/wiki/Build-on-Ubuntu-24.04

### MXE Cross compile for Windows using Linnux

```bash
MXE_TARGETS=x86_64-w64-mingw32.static make -j$(nproc) qt5 lua luabind bullet assimp freeglut glew sdl2
```

WIP