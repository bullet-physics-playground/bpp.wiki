## Ubuntu 16.04

```bash
sudo apt install git libbullet-dev libassimp-dev libqglviewer-dev qt5-default
```
WIP
```bash
git clone https://github.com/bullet-physics-playground/bpp
cd bpp
qmake
make -j $(nproc)
./bpp
```
