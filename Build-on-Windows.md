### MSYS2

MSYS2 is a collection of tools and libraries that provide an easy-to-use environment for building, installing, and running native Windows software.

![bpp-0.1.6-msys2-x86_64.png](pics/bpp-0.1.6-msys2-x86_64.png)

See [Build on Windows with MSYS2](Build-on-Windows-with-MSYS2).

### Windows Subsystem for Linux (WSL)

For Windows 10/11, see [Install WSL](https://learn.microsoft.com/en-us/windows/wsl/install) and [Ubuntu on WSL](https://ubuntu.com/desktop/wsl).

Install Ubuntu 24.04 and follow the build instructions at [Build on Ubuntu 24.04](Build-on-Ubuntu-24.04).

### MXE cross-compilation from Linux

```bash
MXE_TARGETS=x86_64-w64-mingw32.static make -j$(nproc) qt5 lua luabind bullet assimp freeglut glew sdl2
```

**Work in progress.**