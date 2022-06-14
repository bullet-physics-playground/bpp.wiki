The native Windows build is complicated and error-prone. As of 2016-06 the preferred way by [@koppi](https://github.com/koppi) to build bpp for Windows is to cross-compile bpp using [mxe](http://mxe.cc/):

```bash
cd /opt
git clone https://github.com/mxe/mxe.git
cd mxe
export PATH=`pwd`/usr/bin/:$PATH
nice make MXE_TARGETS='i686-w64-mingw32.shared' qt5  QT5_BUILD_TYPE=-debug-and-release lua bullet assimp freeglut glew sdl2
```

Download and build libQGLViewer:
```bash
git clone https://github.com/GillesDebunne/libQGLViewer
cd libQGLViewer
/opt/mxe/usr/i686-w64-mingw32.shared/qt5/bin/qmake
make
```

Download and build bullet:

```bash
apt-get source bullet # bullet_3.06+dfsg.orig.tar.xz
```

```bash
cmake . -DCMAKE_TOOLCHAIN_FILE=/opt/mxe/usr/i686-w64-mingw32.shared/share/cmake/mxe-conf.cmake -DBUILD_DEMOS:BOOL=OFF -DBUILD_EXTRAS:BOOL=OFF -DBUILD_UNIT_TESTS:BOOL=OFF -DBUILD_SHARED_LIBS:BOOL=ON -DBUILD_TESTING:BOOL=OFF -Wno-dev . -G "Unix Makefiles"
make
make install
```

Download and build luabind:

```bash
apt-get source luabind # luabind-0.9.1+git20150823+dfsg
```

```bash
cmake . -DCMAKE_TOOLCHAIN_FILE=/opt/mxe/usr/i686-w64-mingw32.shared/share/cmake/mxe-conf.cmake -DBUILD_SHARED_LIBS:BOOL=ON -Wno-dev . -G "Unix Makefiles"
make
make install
```

WIP..