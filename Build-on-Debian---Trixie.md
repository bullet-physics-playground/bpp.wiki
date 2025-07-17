```bash
sudo apt -y install libbullet-dev libassimp-dev liblua5.1-dev libluabind-dev \
                    freeglut3-dev libglew-dev qtbase5-dev git g++ make libsdl2-dev \
                    libqglviewer-dev-qt5 libqscintilla2-qt5-dev
```

Optional but recommended run-time dependencies:

* OpenSCAD from https://openscad.org

```bash
sudo apt -y install openscad
```

* POV-Ray from http://www.povray.org

```bash
sudo apt -y install povray povray-examples
```

For development Qt Creator is recommended:
```bash
sudo apt -y install qtcreator
```

Build and run BPP within Qt Creator:
```bash
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
qtcreator bpp.pro
```

Build and run BPP from command-line:
```bash
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
QT_SELECT=qt5 qmake CONFIG+=debug_and_release
make -j $(nproc)

debug/bpp   # run debug
release/bpp # run release
```