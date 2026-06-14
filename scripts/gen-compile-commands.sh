#!/bin/sh
set -e
cd "$(dirname "$0")/.."
: "${CROSS_COMPILE:?'$CROSS_COMPILE is not set'}"

python3 linux/scripts/clang-tools/gen_compile_commands.py -d linux -o linux/compile_commands.json

make -C opensbi clean
bear --output opensbi/compile_commands.json -- \
	make -C opensbi CROSS_COMPILE=$CROSS_COMPILE PLATFORM=generic -j"$(nproc)"
