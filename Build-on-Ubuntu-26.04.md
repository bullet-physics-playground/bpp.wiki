```bash
sudo apt -y install libbullet-dev libassimp-dev liblua5.1-dev libluabind-dev  \
                    libqglviewer-headers libqglviewer-dev-qt5 freeglut3-dev libglew-dev \
                    libsdl2-dev git g++ libqscintilla2-qt5-dev help2man openscad povray povray-examples
```

For development Qt Creator is recommended:
```bash
sudo apt -y install qtcreator
```

Build and run BPP within Qt Creator:
```bash
git clone https://github.com/bullet-physics-playground/bpp
cd bpp
qtcreator bpp.pro
```

Build and run BPP from command-line:
```bash
git clone https://github.com/bullet-physics-playground/bpp
cd bpp
QT_SELECT=qt5 qmake CONFIG+=debug_and_release
make -j $(nproc)
release/bpp
```