#!/bin/sh
set -e
cd "$(dirname "$0")/.."

clone() { # url tag dir
    [ -d "$3" ] && return
    git clone --depth 1 -b "$2" "$1" "$3"
    git -C "$3" switch -c my-main
}

clone git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git v6.19 linux
clone https://github.com/riscv-software-src/opensbi.git v1.8 opensbi
clone https://git.busybox.net/busybox 1_37_0 busybox
