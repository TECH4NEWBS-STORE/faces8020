#!/bin/sh
# Builds the noarch RPM. Run on the host: ./build.sh  (uses podman)
set -e
cd "$(dirname "$0")"
if [ -z "$IN_BUILD" ]; then
  podman image exists faces8020-build || podman build -t faces8020-build -f Containerfile .
  exec podman run --rm -e IN_BUILD=1 -v "$PWD":/src:z faces8020-build sh /src/build.sh
fi
V=$(sed -n 's/^Version: *//p' rpm/harbour-faces8020.spec)
W=/tmp/rpmbuild
D=/tmp/harbour-faces8020-$V
rm -rf $W $D
mkdir -p $W/SOURCES $D
cp -r qml face harbour-faces8020.desktop $D/
cp face/Themes.js $D/qml/
printf '.pragma library\nvar VERSION = "%s"\n' "$V" > $D/qml/Version.js
python3 tools/make_icon.py $D
mkdir -p icons && cp $D/icons/*.png icons/ && cp $D/logo-preview.png . && rm $D/logo-preview.png
tar -C /tmp -czf $W/SOURCES/harbour-faces8020-$V.tar.gz harbour-faces8020-$V
rpmbuild --define "_topdir $W" -bb rpm/harbour-faces8020.spec
mkdir -p dist
cp $W/RPMS/noarch/*.rpm dist/
echo "built: $(ls dist)"
