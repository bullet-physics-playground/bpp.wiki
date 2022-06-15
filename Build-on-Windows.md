The native Windows build is complicated and error-prone. As of 2016-06 the preferred way by [@koppi](https://github.com/koppi) to build bpp for Windows is to cross-compile bpp using [MXE](http://mxe.cc/):

```bash
cd /opt
git clone https://github.com/mxe/mxe.git
cd mxe
export PATH=`pwd`/usr/bin/:$PATH
nice make MXE_TARGETS='x86_64-w64-mingw32.shared-cmake' qt5  QT5_BUILD_TYPE=-debug-and-release lua bullet assimp freeglut glew sdl2
```

Download and build libQGLViewer:
```bash
git clone https://github.com/GillesDebunne/libQGLViewer
cd libQGLViewer
/opt/mxe/usr/x86_64-w64-mingw32.shared-cmake/qt5/bin/qmake
make
```

Download and build luabind:

```bash
apt-get source luabind # luabind-0.9.1+git20150823+dfsg
```

```bash
x86_64-w64-mingw32.shared-cmake . -DBUILD_SHARED_LIBS:BOOL=ON -Wno-dev . -G "Unix Makefiles"
make
make install
```

WIP..