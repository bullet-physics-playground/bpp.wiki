Two ways to build bpp on Windows:

### MSYS2

MSYS2 is a collection of tools and libraries that provide an easy-to-use environment for building, installing, and running native Windows software. Building this way produces a genuine native `bpp.exe`, with no virtual machine or Linux compatibility layer involved.

See [Build on Windows with MSYS2](Build-on-Windows-with-MSYS2).

### Windows Subsystem for Linux (WSL)

WSL runs an actual Linux distribution alongside Windows, so bpp builds and runs exactly as it would on that distribution's own hardware -- the simplest route if you're already comfortable building on Linux, at the cost of running inside WSL rather than as a native Windows app.

For Windows 10/11, see [Install WSL](https://learn.microsoft.com/en-us/windows/wsl/install) and [Ubuntu on WSL](https://ubuntu.com/desktop/wsl).

Install Ubuntu 24.04 and follow the build instructions at [Build on Ubuntu 24.04](Build-on-Ubuntu-24.04).

---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
