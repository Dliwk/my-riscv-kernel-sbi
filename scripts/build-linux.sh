#!/bin/sh
set -e
cd "$(dirname "$0")/.."
: "${CROSS_COMPILE:?'$CROSS_COMPILE is not set'}"

m="make -C linux ARCH=riscv CROSS_COMPILE=$CROSS_COMPILE"
$m defconfig
linux/scripts/kconfig/merge_config.sh -m -O linux linux/.config config/my.config
$m olddefconfig
$m -j"$(nproc)" Image

mkdir -p output
cp linux/arch/riscv/boot/Image output/
