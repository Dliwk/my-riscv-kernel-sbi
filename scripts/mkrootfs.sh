#!/bin/sh
set -e
cd "$(dirname "$0")/.."
: "${APP_CC:?'$APP_CC is not set'}"

r=output/rootfs
rm -rf "$r"
mkdir -p "$r"/bin "$r"/proc "$r"/sys "$r"/dev

cp output/busybox "$r"/bin/

"$APP_CC" -static -O2 -Wall -o "$r"/bin/app app/main.c
cp rootfs/init "$r"/init
chmod +x "$r"/init

( cd "$r" && find . | cpio -o -H newc ) | gzip -9 > output/rootfs.cpio.gz
