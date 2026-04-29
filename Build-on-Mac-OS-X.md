```bash
brew install git povray openscad qt5 assimp cmake sdl freeglut
```

```bash
cd
git clone https://github.com/bullet-physics-playground/luabind
cd luabind && mkdir build && cd build
cmake -DCMAKE_POLICY_VERSION_MINIMUM="3.5" .. && make && sudo make install
```

```bash
cd
git clone https://github.com/GillesDebunne/libQGLViewer
cd libQGLViewer/QGLViewer
qmake && make && sudo make install
```

```bash
cd
git clone https://github.com/bullet-physics-playground/bpp
cd bpp
qmake && make release
```

Run bpp:

```bash
open release/bpp.app
```
