## Debian

* [Build on Debian/Jessie](Build-on-Debian---Jessie)

## Ubuntu

* [Build on Ubuntu 14.04](Build-on-Ubuntu-14.04)
* [Build on Ubuntu 16.04](Build-on-Ubuntu-16.04)

## OpenSUSE 12.1

* [This link](https://jholsenback.wordpress.com/2012/11/28/installing-koppis-bullet-physics-playground) refers to the install instructions of an older, Qt4 based version of BPP.

## OpenSUSE 13.2

* Install with Zypper:
```bash
sudo zypper install qt-creator freeglut-devel glew glew-devel lua lua-devel
sudo zypper install libbullet-devel
```

* Install [libQGLViewer](http://libqglviewer.com):
```bash
wget -c http://libqglviewer.com/src/libQGLViewer-2.6.3.tar.gz
tar xvf libQGLViewer-2.6.3.tar.gz
cd libQGLViewer-2*
qmake
make -j $(nproc)
sudo make install
```

* Install [boost](http://www.boost.org):

  http://software.opensuse.org/download.html?project=openSUSE%3A13.2&package=boost

* Install boost-bjam:
```bash
sudo zypper install boost-bjam boost-devel
```

* Install [luabind](http://www.rasterbar.com/products/luabind.html):
```bash
sudo zypper install automake boost-bjam cmake libtool
WIP...
```

* Build and run BPP

```bash
sudo zypper install git-core
git clone https://github.com/bullet-physics-playground/bpp --depth=1
cd bpp
qmake
make -j $(nproc)
./bpp
```