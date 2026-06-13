#!/bin/sh
set -e
cd "$(dirname "$0")/.."
: "${APP_CC:?'$APP_CC is not set'}"

prefix="${APP_CC%gcc}"
m="make -C busybox ARCH=riscv CROSS_COMPILE=$prefix"

$m defconfig
# drop applets that fail to build
sed -i \
	-e 's/# CONFIG_STATIC is not set/CONFIG_STATIC=y/' \
	-e 's/^CONFIG_TC=y/# CONFIG_TC is not set/' \
	-e 's/^CONFIG_SHA1_HWACCEL=y/# CONFIG_SHA1_HWACCEL is not set/' \
	-e 's/^CONFIG_SHA256_HWACCEL=y/# CONFIG_SHA256_HWACCEL is not set/' \
	busybox/.config
yes "" | $m oldconfig
$m -j"$(nproc)"

mkdir -p output
cp busybox/busybox output/
