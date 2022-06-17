Install MSYS2 from https://www.msys2.org/ .

Next, run:
```bash
pacman -Syu
pacman -S --needed base-devel mingw-w64-x86_64-toolchain mingw-w64-x86_64-qt-creator
pacman -S --needed mingw-w64-x86_64-qt5 mingw-w64-x86_64-assimp mingw-w64-x86_64-freeglut mingw-w64-x86_64-glew mingw-w64-x86_64-SDL2
pacman -S --needed mingw-w64-x86_64-boost mingw-w64-x86_64-bullet mingw-w64-x86_64-lua51 unzip cmake
```

Run "MSYS MinGW 64-bit" from Start menu:
```bash
...
```


WIP..