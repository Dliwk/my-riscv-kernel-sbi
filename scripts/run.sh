#!/bin/sh
set -e
cd "$(dirname "$0")/.."

qemu-system-riscv64 \
	-machine virt \
	-m 256m \
	-nographic \
  -cpu "rv64,zkr=on" \
	-bios output/fw_dynamic.bin \
	-kernel output/Image \
	-initrd output/rootfs.cpio.gz \
	-append "console=ttyS0 earlycon" \
	"$@"
