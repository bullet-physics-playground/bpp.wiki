The native Windows build is complicated and error-prone. As of 2016-06 the preferred way by [@koppi](https://github.com/koppi) to build bpp for Windows is to cross-compile bpp using [MXE](http://mxe.cc/):

```bash
cd /opt
git clone https://github.com/mxe/mxe.git
cd mxe
export PATH=`pwd`/usr/bin/:$PATH
nice make MXE_TARGETS='x86_64-w64-mingw32.shared' qt5  QT5_BUILD_TYPE=-debug-and-release lua assimp freeglut glew sdl2
```

Download and build libQGLViewer:
```bash
git clone https://github.com/GillesDebunne/libQGLViewer
cd libQGLViewer
/opt/mxe/usr/x86_64-w64-mingw32.shared/qt5/bin/qmake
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

bullet3, see: https://pybullet.org/Bullet/phpBB3/viewtopic.php?p=31552#p31552 :

```bash
x86_64-w64-mingw32.shared-cmake . -DINSTALL_LIBS=ON -DBUILD_CPU_DEMOS=OFF -DBUILD_DEMOS=OFF -DBUILD_EXTRAS=OFF -DBUILD_MULTITHREADING=OFF -DBUILD_UNIT_TESTS=OFF -DUSE_CUSTOM_VECOR_MATH=OFF -DUSE_DOUBLE_PRECISION=OFF -DUSE_GLUT=OFF -DUSE_GRAPHICAL_BENCHMARK=OFFH
make
make install
```

Clone, build bpp (WIP):

```bash
/opt/mxe/usr/x86_64-w64-mingw32.shared/qt5/bin/qmake CONFIG+=debug
make
```

WIP..