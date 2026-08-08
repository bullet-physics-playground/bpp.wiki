Install the build dependencies with [Homebrew](https://brew.sh/):
```bash
brew install git povray openscad qt@5 assimp cmake bullet lua boost sdl2 sdl12-compat freeglut
```

Clone and build the luabind fork bpp depends on:
```bash
cd
git clone https://github.com/bullet-physics-playground/luabind --depth=1
cd luabind && mkdir build && cd build
cmake -DCMAKE_POLICY_VERSION_MINIMUM="3.5" .. && make && sudo make install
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
