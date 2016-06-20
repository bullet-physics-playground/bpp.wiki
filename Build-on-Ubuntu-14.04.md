```bash
sudo apt -y install libbullet-dev libassimp-dev liblua5.2-dev libluabind-dev \
                    freeglut3-dev libglew-dev qt5-default git g++
```

For development Qt Creator is recommended:
```bash
sudo apt -y install qtcreator
```

On [Ubuntu 14.04](http://packages.ubuntu.com/trusty/libqglviewer-dev) the package libqglviewer-dev is linked against Qt4 , BPP needs a version of libqglviewer linked against Qt5:
```bash
# this will break other apps that require the libqglviewer Debian package linked against Qt4
sudo apt remove --purge libqglviewer*
sudo apt-get install devscripts qttools5-dev qttools5-dev-tools
apt-get source libqglviewer-dev
cd libqglviewer-2.*
QT_SELECT=qt5 qmake
make -j $(nproc)
sudo make install
```

Library versions on Ubuntu 14.04:
```
libassimp-dev       3.0~dfsg-2
libbullet-dev      2.81-rev2613
liblua5.2-dev   5.1.5-5ubuntu0.1
libluabind-dev    0.9.1+dfsg-8
freeglut3-dev     2.8.1-1
libglew-dev      1.10.0-3
libqglviewer-dev  2.5.0+dfsg-1
qt5-default       5.2.1+dfsg-1
```

Optional but recommended run-time dependencies:

* OpenSCAD from http://www.openscad.org/downloads.html#snapshots

```bash
wget -qO - http://files.openscad.org/OBS-Repository-Key.pub | sudo apt-key add -
sudo nano /etc/apt/sources.list.d/openscad.list
```

```ini
deb http://download.opensuse.org/repositories/home:/t-paul/xUbuntu_14.04/ ./
```

```bash
sudo apt update
sudo apt install openscad-nightly
```

* POV-Ray  from http://www.povray.org

```bash
sudo apt -y install openscad povray povray-examples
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