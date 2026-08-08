> **Deprecated.** See [Build on Debian Trixie](Build-on-Debian---Trixie) for the currently recommended instructions.

Install the build dependencies:
```bash
sudo apt -y install libbullet-dev libassimp-dev liblua5.1-dev libluabind-dev \
                    libglew-dev qtbase5-dev git g++ make libsdl2-dev \
                    libqglviewer-dev-qt5 help2man openscad povray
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
