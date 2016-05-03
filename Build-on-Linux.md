## Ubuntu 14.04

WIP

## Ubuntu 16.04

```bash
sudo apt install git libbullet-dev libassimp-dev libqglviewer-dev lua5.2 libluabind-dev qt5-default
```
Library versions:
```
libbullet-dev   2.83.6+dfsg-3
libassimp-dev      3.2~dfsg-3
libqglviewer-dev 2.6.3+dfsg1
lua5.2           5.2.4-1
libluabind-dev   0.9.1+dfsg-1
qt5-default      5.5.1+dfsg-1
```

```bash
git clone https://github.com/bullet-physics-playground/bpp
cd bpp
qmake
make -j $(nproc)
./bpp
```