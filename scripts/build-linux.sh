#!/bin/sh
set -e
cd "$(dirname "$0")/.."
if [ ! -f linux/.config ]; then
	make -C linux ARCH=riscv CROSS_COMPILE=riscv64-unknown-linux-gnu- defconfig
	linux/scripts/kconfig/merge_config.sh -m -O linux linux/.config config/my.config
	make -C linux ARCH=riscv CROSS_COMPILE=riscv64-unknown-linux-gnu- olddefconfig
fi
make -C linux ARCH=riscv CROSS_COMPILE=riscv64-unknown-linux-gnu- -j"$(nproc)" Image

mkdir -p output
cp linux/arch/riscv/boot/Image output/
