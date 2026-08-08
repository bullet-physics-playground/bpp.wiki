Build and install a Debian/Ubuntu package:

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

Then run BPP from the Ubuntu program launcher (Windows key + search, type “bpp”).
