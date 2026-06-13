#!/bin/sh
set -e
cd "$(dirname "$0")/.."
: "${CROSS_COMPILE:?'$CROSS_COMPILE is not set'}"

make -C opensbi CROSS_COMPILE=$CROSS_COMPILE PLATFORM=generic -j"$(nproc)"

mkdir -p output
cp opensbi/build/platform/generic/firmware/fw_dynamic.bin output/
