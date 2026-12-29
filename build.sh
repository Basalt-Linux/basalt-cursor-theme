#!/bin/sh
set -e
cd "$(dirname "$0")"
dpkg-buildpackage -us -uc -b
mkdir -p debs
mv ../basalt-cursor-theme_*.deb debs/
rm -f ../basalt-cursor-theme_*.buildinfo ../basalt-cursor-theme_*.changes
echo "Package built in debs/"
