Install MSYS2 from https://www.msys2.org/. For background on setting up a MinGW toolchain, see https://gist.github.com/Bluexin/1c58d9b6d707f755b66a94314e3dfd32.

Next, run:
```bash
pacman -Syu
pacman -S --needed mingw-w64-x86_64-github-cli git base-devel mingw-w64-x86_64-toolchain mingw-w64-x86_64-qt-creator mingw-w64-x86_64-qt5 mingw-w64-x86_64-assimp mingw-w64-x86_64-glew mingw-w64-x86_64-SDL2 mingw-w64-x86_64-boost mingw-w64-x86_64-lua51 unzip mingw-w64-x86_64-cmake mingw-w64-x86_64-ninja mingw-w64-x86_64-bullet mingw-w64-x86_64-angleproject mingw-w64-x86_64-freeglut pacman -S mingw-w64-x86_64-nsis
```

Run "MSYS2 MinGW 64-bit" from the Start menu.

Clone and build the luabind fork:
```bash
cd
git clone https://github.com/bullet-physics-playground/luabind --depth=1
cd luabind && mkdir build && cd build
cmake -DCMAKE_POLICY_VERSION_MINIMUM="3.5" ..
ninja
```

Clone and build libQGLViewer:
```bash
cd
git clone https://github.com/GillesDebunne/libQGLViewer --depth=1
cd libQGLViewer
cd QGLViewer
qmake-qt5
make
```

Clone and build bpp:
```bash
cd
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
qmake-qt5
make
windeployqt-qt5.exe --release --compiler-runtime --angle release/bpp.exe
cp /mingw64/bin/SDL2.dll release/
cp /mingw64/bin/lua51.dll release/
cp /mingw64/bin/libLinearMath.dll release/
cp /mingw64/bin/libBullet* release/
cp /mingw64/bin/libassimp-6.dll release/
cp ../libQGLViewer/QGLViewer/QGLViewer3.dll release/
```

Then run bpp:
```bash
release/bpp.exe
```

Build the bpp installer (optional):
```bash
makensis.exe bpp.nsi
```