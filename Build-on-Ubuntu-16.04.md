```bash
sudo apt -y install libbullet-dev libassimp-dev lua5.2-dev libluabind-dev  \
                    libqglviewer-dev freeglut3-dev libglew-dev qt5-default \
                    git g++
```

Library versions:
```
libassimp-dev       3.2~dfsg-3
libbullet-dev    2.83.6+dfsg-3
lua5.2            5.2.4-1
libluabind-dev    0.9.1+dfsg-1
libqglviewer-dev  2.6.3+dfsg1
freeglut3-dev     2.8.1-2
libglew-dev      1.13.0-2
qt5-default       5.5.1+dfsg-1
openscad        2015.03-1+df
```

Optional but recommended run-time dependencies:

* OpenSCAD from http://www.openscad.org/downloads.html#snapshots

```bash
wget -qO - http://files.openscad.org/OBS-Repository-Key.pub | sudo apt-key add -
sudo nano /etc/apt/sources.list.d/openscad.list
```

```ini
deb http://download.opensuse.org/repositories/home:/t-paul/xUbuntu_16.04/ ./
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