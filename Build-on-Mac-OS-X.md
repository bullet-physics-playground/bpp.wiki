> **Prebuilt binaries:** every [tagged release](https://github.com/bullet-physics-playground/bpp/releases)
> is built automatically for both Apple Silicon (`bpp-<version>-macos-arm64.zip`) and
> Intel (`bpp-<version>-macos-x86_64.zip`) -- download one and run `bpp.app` directly
> if you don't need to build from source.

## Build using Homebrew

Install the build dependencies with [Homebrew](https://brew.sh/):
```bash
brew install git povray openscad qt@5 assimp cmake bullet lua boost sdl2 sdl12-compat sdl2_mixer freeglut
```

`qt@5` is keg-only (Homebrew won't put it on `PATH` automatically, since other
Qt versions may be installed too), so add it for the rest of these steps:
```bash
export PATH="$(brew --prefix qt@5)/bin:$PATH"
```

Clone and build the luabind fork bpp depends on. `CMAKE_INSTALL_PREFIX` needs
to be set explicitly to Homebrew's own prefix -- CMake otherwise defaults to
`/usr/local`, which isn't where Homebrew lives on Apple Silicon
(`/opt/homebrew`):
```bash
cd
git clone https://github.com/bullet-physics-playground/luabind --depth=1
cd luabind && mkdir build && cd build
cmake -DCMAKE_POLICY_VERSION_MINIMUM="3.5" -DCMAKE_INSTALL_PREFIX="$(brew --prefix)" ..
make && sudo make install
```

Clone and build libQGLViewer:
```bash
cd
git clone https://github.com/GillesDebunne/libQGLViewer --depth=1
cd libQGLViewer/QGLViewer
qmake && make && sudo make install
```

Clone and build bpp:
```bash
cd
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
qmake && make release
```

Run bpp:
```bash
open release/bpp.app
```

## Build using MacPorts

Or on older Macs install the build dependencies with [MacPorts](https://macports.org):
```bash
sudo port install git povray openscad qt5 cmake bullet lua boost libsdl2 libsdl2_mixer freeglut
```

Clone and build the luabind fork bpp depends on:
```bash
cd
git clone https://github.com/bullet-physics-playground/luabind --depth=1
cd luabind && mkdir build && cd build
cmake -DCMAKE_POLICY_VERSION_MINIMUM="3.5" ..
make && sudo make install
```

Clone and build libQGLViewer:
```bash
cd
git clone https://github.com/GillesDebunne/libQGLViewer --depth=1
cd libQGLViewer/QGLViewer
/opt/local/libexec/qt5/bin/qmake && make && sudo make install
```

Clone and build bpp:
```bash
cd
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
/opt/local/libexec/qt5/bin/qmake && make release
```

Run bpp:
```bash
open release/bpp.app
```

---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
