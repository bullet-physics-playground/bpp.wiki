> **Known issue:** Ubuntu 25.10 defaults to Wayland, and libQGLViewer has not yet been patched to support it. Until that is fixed, prefer [Build on Ubuntu 26.04](Build-on-Ubuntu-26.04) or run under Xorg.

Install the build dependencies:
```bash
sudo apt -y install libbullet-dev libassimp-dev liblua5.1-dev libluabind-dev  \
                    libqglviewer-headers libqglviewer-dev-qt5 libglew-dev \
                    libsdl2-dev git g++ help2man openscad povray
```

For development, Qt Creator is recommended:
```bash
sudo apt -y install qtcreator
```

Build and run BPP within Qt Creator:
```bash
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
qtcreator bpp.pro
```

Build and run BPP from the command line:
```bash
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
QT_SELECT=qt5 qmake CONFIG+=debug_and_release
make -j $(nproc) debug
make -j $(nproc) release

debug/bpp     # run the debug build
release/bpp   # run the release build
```

Alternatively, build and install a `.deb` package: see [Build a Debian/Ubuntu package](Build-a-Debian---Ubuntu-package).
