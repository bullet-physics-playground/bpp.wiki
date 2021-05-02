```bash
sudo apt -y install libbullet-dev libassimp-dev liblua5.2-dev libluabind-dev  \
                    libqglviewer-headers libqglviewer-dev-qt5 freeglut3-dev libglew-dev \
                    libsdl2-dev git g++
```

The build on Ubuntu 20.04 compiles fine, but fails to run with an assertion, see [issue #11](https://github.com/bullet-physics-playground/bpp/issues/26) for that failing assertion in luabind.

Optional but recommended run-time dependencies:

* OpenSCAD from http://www.openscad.org/downloads.html#snapshots

```bash
wget -qO - http://files.openscad.org/OBS-Repository-Key.pub | sudo apt-key add -
sudo nano /etc/apt/sources.list.d/openscad.list
```

```ini
deb http://download.opensuse.org/repositories/home:/t-paul/xUbuntu_20.04/ ./
```

```bash
sudo apt update
sudo apt -y install openscad-nightly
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
QT_SELECT=qt5 qmake
make -j $(nproc)
./bpp
```
