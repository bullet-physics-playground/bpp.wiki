> **Prebuilt packages:** every [tagged release](https://github.com/bullet-physics-playground/bpp/releases)
> already includes a `.deb` for Ubuntu (noble, resolute) and Debian (bookworm,
> trixie), amd64 and arm64 -- download and `sudo apt install ./bpp_*.deb`
> directly if you just want to install bpp.

Run this from inside a cloned `bpp` checkout to build and install a real
`.deb`, using the packaging metadata already in the repo's `debian/`
directory:

```bash
sudo apt -qq -y install devscripts equivs
mk-build-deps -i -s sudo -t "apt --yes --no-install-recommends"
TARGET=$(. /etc/lsb-release && echo $DISTRIB_CODENAME)
VERSION="$(git describe --tags | sed -e "s/^v//" -e "s/-/+git/")"
dch --create --distribution ${TARGET} --package bpp --newversion ${VERSION}~${TARGET}1 "Automatic build from Github"
dpkg-buildpackage -b -rfakeroot -us -uc
cd ..
sudo dpkg -i bpp*.deb
sudo apt -f install
```

* `mk-build-deps` reads `debian/control` and installs exactly the packages
  bpp needs to build, rather than the (slightly different) list the
  per-distribution wiki pages install for a plain `qmake`/`make` build.
* `dch --create` writes a fresh `debian/changelog` entry versioned off the
  nearest git tag, which is what lets `dpkg-buildpackage` produce an
  installable, correctly-versioned `.deb` instead of failing on a missing
  changelog.
* `dpkg-buildpackage -b` does the actual build, unsigned (`-us -uc`) since
  this is a local/CI build, not a package meant for a Debian archive.
* The final two lines install the `.deb` that lands in the parent
  directory; `apt -f install` pulls in any runtime dependency `dpkg -i`
  itself can't resolve.

Then run BPP from the Ubuntu program launcher (Windows key + search, type “bpp”).

---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
