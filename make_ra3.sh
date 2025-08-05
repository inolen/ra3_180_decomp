#!/usr/bin/env bash

set -ex

export CC=$PWD/toolchain/build/sysroot/usr/bin/i486-linux-gnu-gcc

make -C ra3-sdk "$@"
