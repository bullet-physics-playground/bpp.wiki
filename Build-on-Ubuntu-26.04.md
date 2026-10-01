This is the currently recommended Ubuntu release for building bpp.

> **Prebuilt package:** every [tagged release](https://github.com/bullet-physics-playground/bpp/releases)
> includes `bpp_<version>-1resolute_amd64.deb` (and `arm64`) -- download and
> `sudo apt install ./bpp_*.deb` directly if you don't need to build from
> source.

Install the build dependencies:
```bash
sudo apt -y install libbullet-dev libassimp-dev liblua5.1-dev libluabind-dev  \
                    libqglviewer-headers libqglviewer-dev-qt5 libglew-dev \
                    libsdl2-dev libsdl2-mixer-dev git g++ help2man openscad povray
```

`libluabind-dev` is the C++/Lua binding layer every bpp script runs through,
`libqglviewer-dev-qt5` is the Qt-based 3D viewer widget the GUI is built on
(Ubuntu splits its headers into the separate `libqglviewer-headers` package),
and `libsdl2-mixer-dev` provides the sound playback (ticks, bells, ...) some
demos use.

For development, Qt Creator is recommended:
```bash
sudo apt -y install qtcreator
```

`bpp.pro` is a qmake project, so Qt Creator can open, build, run and debug it
directly with no extra configuration.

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

`CONFIG+=debug_and_release` builds both configurations side by side instead
of one replacing the other, so a debug build (for `gdb`) stays available
alongside the optimized release build.

Alternatively, build and install a `.deb` package: see [Build a Debian/Ubuntu package](Build-a-Debian---Ubuntu-package).

## Optional: enable in-process POV-Ray rendering (`USE_VFE`)

By default, F6 quick-render shells out to the external `povray` binary. An
experimental `USE_VFE` build flag instead embeds POV-Ray's own VFE (Virtual
Front End) API directly into bpp, giving F6 an in-process live preview and a
real cancel (Esc) instead of only killing a subprocess. It requires building
POV-Ray from source as a sibling checkout next to `bpp/` — the system
`povray` package installed above isn't enough on its own.

Install the packages needed to build POV-Ray from source:
```bash
sudo apt -y install autoconf automake libtool pkg-config \
                    libboost-dev libboost-date-time-dev \
                    zlib1g-dev libpng-dev libjpeg-dev libtiff-dev
```

Clone POV-Ray as a sibling checkout of `bpp/` (not inside it) and configure it:
```bash
cd ..
git clone https://github.com/POV-Ray/povray --depth=1
cd povray/unix
./prebuild.sh
cd ..
./configure
cd ../bpp
```

Build the Linux VFE static library, then bpp itself with `USE_VFE=1`:
```bash
cd povray-linux
qmake povvfe.pro
make -j $(nproc)
cd ..

QT_SELECT=qt5 qmake "USE_VFE=1" CONFIG+=debug_and_release
make -j $(nproc) debug
make -j $(nproc) release
```

See [`povray-linux/README.md`](https://github.com/bullet-physics-playground/bpp/blob/master/povray-linux/README.md)
in the bpp repo for build gotchas (qmake source-file collisions, required
AVX/FMA compiler flags) if something goes wrong.

---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
