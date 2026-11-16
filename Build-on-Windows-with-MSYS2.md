> **Prebuilt binaries:** every [tagged release](https://github.com/bullet-physics-playground/bpp/releases)
> includes an installer, `bpp-<version>-win-x64.exe` -- download and run it
> directly if you don't need to build from source.

Install MSYS2 from https://www.msys2.org/. For background on setting up a MinGW toolchain, see https://gist.github.com/Bluexin/1c58d9b6d707f755b66a94314e3dfd32.

MSYS2's MinGW-w64 packages give bpp a native Windows build (no POSIX
compatibility layer, unlike Cygwin), with `pacman` handling every dependency
except luabind and libQGLViewer, which are built from source below.

These instructions use MSYS2's **UCRT64** environment (its default, built on
Windows' Universal C Runtime), as bpp's CI and its release installers do
since November 2026. An older setup in the MINGW64 environment still builds,
but its packages are separate (`mingw-w64-x86_64-*` rather than
`mingw-w64-ucrt-x86_64-*`), so install the ones below and work in the
UCRT64 shell.

Next, run:
```bash
pacman -Syu
pacman -S --needed mingw-w64-ucrt-x86_64-github-cli git base-devel mingw-w64-ucrt-x86_64-toolchain mingw-w64-ucrt-x86_64-make mingw-w64-ucrt-x86_64-qt-creator mingw-w64-ucrt-x86_64-qt5 mingw-w64-ucrt-x86_64-assimp mingw-w64-ucrt-x86_64-glew mingw-w64-ucrt-x86_64-SDL2 mingw-w64-ucrt-x86_64-SDL2_mixer mingw-w64-ucrt-x86_64-boost mingw-w64-ucrt-x86_64-lua51 unzip mingw-w64-ucrt-x86_64-cmake mingw-w64-ucrt-x86_64-ninja mingw-w64-ucrt-x86_64-bullet mingw-w64-ucrt-x86_64-angleproject mingw-w64-ucrt-x86_64-freeglut mingw-w64-ucrt-x86_64-nsis
```

Run "MSYS2 UCRT64" from the Start menu, and use that shell for everything below.

Clone and build the luabind fork -- the C++/Lua binding layer every bpp
script runs through; no MSYS2 package exists for it, so it's always built
from source:
```bash
cd
git clone https://github.com/bullet-physics-playground/luabind --depth=1
cd luabind && mkdir build && cd build
cmake -DCMAKE_POLICY_VERSION_MINIMUM="3.5" ..
ninja
```

Clone and build libQGLViewer, the Qt-based 3D viewer widget bpp's GUI is
built on (also not packaged for MSYS2):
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
cp /ucrt64/bin/libjpeg-8.dll release/
cp /ucrt64/bin/libtiff-6.dll release/
cp /ucrt64/bin/SDL2.dll release/
cp /ucrt64/bin/SDL2_mixer.dll release/
cp /ucrt64/bin/lua51.dll release/
cp /ucrt64/bin/libLinearMath.dll release/
cp /ucrt64/bin/libBullet* release/
cp /ucrt64/bin/libassimp-6.dll release/
cp ../libQGLViewer/QGLViewer/QGLViewer3.dll release/
```

`windeployqt` only bundles Qt's own DLLs; everything bpp links against
outside Qt (Bullet, assimp, Lua, SDL2, libQGLViewer, ...) has to be copied
in by hand, which is what the `cp` lines above do.

Then run bpp:
```bash
release/bpp.exe
```

Build the bpp installer (optional), using the NSIS script `bpp.nsi` already
in the repo to package the `release/` folder into a single `.exe` installer:
```bash
makensis.exe bpp.nsi
```

## Optional: enable in-process POV-Ray rendering (`USE_VFE`)

Experimental, and — unlike the Linux build — untested beyond compiling; see
[`povray-mingw/README.md`](https://github.com/bullet-physics-playground/bpp/blob/master/povray-mingw/README.md)
in the bpp repo for the full picture, including the AGPLv3/LGPL licensing
implications of statically linking POV-Ray's core into bpp.

Install the extra MinGW-w64 packages POV-Ray's core needs (`boost` is
already covered by the packages installed above):
```bash
pacman -S --needed mingw-w64-ucrt-x86_64-zlib mingw-w64-ucrt-x86_64-libpng \
                    mingw-w64-ucrt-x86_64-libjpeg-turbo mingw-w64-ucrt-x86_64-libtiff \
                    mingw-w64-ucrt-x86_64-pkgconf
```

Clone POV-Ray as a sibling checkout of `bpp/` (not inside it) — no configure
step is needed on Windows, unlike on Linux:
```bash
cd
git clone https://github.com/POV-Ray/povray --depth=1
```

Build the Windows VFE static library, then bpp itself with `USE_VFE=1`
(`povray-mingw/` has more than one `.pro` file, so name `povvfe.pro`
explicitly):
```bash
cd bpp/povray-mingw
qmake-qt5 povvfe.pro
mingw32-make -j4
cd ..
qmake-qt5 "USE_VFE=1"
mingw32-make
```
---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
