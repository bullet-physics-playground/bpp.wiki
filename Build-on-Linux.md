## Debian/Jessie, Ubuntu 14.04

```bash
sudo apt -y install libbullet-dev libassimp-dev lua5.2 libluabind-dev
sudo apt -y install freeglut3-dev libglew-dev qt5-default
```

The package libqglviewer-dev is linked against Qt4 (on [Debian/Jessie](https://packages.debian.org/jessie/libqglviewer-dev), on [Ubuntu 14.04](http://packages.ubuntu.com/trusty/libqglviewer-dev)), we need a version linked against Qt5:

```bash
apt-get source libqglviewer-dev
cd libqglviewer-2.5.3*
QT_SELECT=qt5 qmake
make -j $(nproc)
sudo make install
```

In case you have a version of the Debian pacakge libqglviewer installed linked against Qt4 remove as a workaround:
```bash
sudo apt remove --purge libqglviewer* # this will break other Debian / apps that require libqglviewer linked against Qt4 however.
```

Library versions on Debian/Jessie:
```
libassimp-dev      3.0~dfsg-3
libbullet-dev     2.82-r2704+d
XXX lua5.1 or lua5.2?
libluabind-dev   0.9.1+dfsg-9
freeglut3-dev    2.8.1-2
libglew-dev     1.10.0-3
libqglviewer-dev 2.5.3+dfsg-4
qt5-default      5.3.2+dfsg-4
```

Library versions on Ubuntu 14.04:
```
libassimp-dev       3.0~dfsg-2
libbullet-dev      2.81-rev2613
XXX lua5.1 or lua5.2 ?
libluabind-dev    0.9.1+dfsg-8
freeglut3-dev     2.8.1-1
libglew-dev      1.10.0-3
libqglviewer-dev  2.5.0+dfsg-1
qt5-default       5.2.1+dfsg-1
```

## Ubuntu 16.04

```bash
sudo apt -y install libbullet-dev libassimp-dev lua5.2 libluabind-dev
sudo apt -y install libqglviewer-dev freeglut3-dev libglew-dev qt5-default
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
```

```bash
sudo apt -y install git
git clone https://github.com/bullet-physics-playground/bpp
cd bpp
QT_SELECT=qt5 qmake
make -j $(nproc)
./bpp
```