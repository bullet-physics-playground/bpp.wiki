Install MSYS2 from https://www.msys2.org/ . See https://gist.github.com/Bluexin/1c58d9b6d707f755b66a94314e3dfd32

Next, run:
```bash
pacman -Syu
pacman -S --needed mingw-w64-x86_64-github-cli git base-devel mingw-w64-x86_64-toolchain mingw-w64-x86_64-qt-creator mingw-w64-x86_64-qt5 mingw-w64-x86_64-assimp mingw-w64-x86_64-glew mingw-w64-x86_64-SDL2 mingw-w64-x86_64-boost mingw-w64-x86_64-lua51 unzip mingw-w64-x86_64-cmake mingw-w64-x86_64-ninja mingw-w64-x86_64-bullet mingw-w64-x86_64-angleproject

```

Run "MSYS MinGW 64-bit" from Start menu

Download and compile luabind fork:
```bash
cd
git clone https://github.com/bullet-physics-playground/luabind
cd luabind && mkdir build && cd build
cmake -DCMAKE_POLICY_VERSION_MINIMUM="3.5" ..
ninja
```

Download and compile and install libQGlViewer:
```bash
cd
git clone https://github.com/GillesDebunne/libQGLViewer
cd libQGLViewer
cd QGLViewer
qmake-qt5
make
cp *.dll /mingw64/bin
```

Download and compile bpp:
```bash
cd
git clone https://github.com/bullet-physics-playground/bpp
cd bpp
qmake-qt5
make
windeployqt-qt5.exe --release --compiler-runtime --no-angle release/bpp.exe
cp /mingw64/bin/SDL2.dll release/
cp /mingw64/bin/lua51.dll release/
cp /mingw64/bin/libLinearMath.dll release/
cp /mingw64/bin/libBullet* release/
cp /mingw64/bin/libassimp-6.dll release/
cp ../libQGLViewer/QGLViewer/QGLViewer3.dll release/
```

And run bpp:
```bash
release/bpp.exe
```

WIP: Figure out howto deploy the app (copy dlls and plugins).