#! /bin/bash

set -euxo pipefail

DEPS_DIR=$(realpath ../python-wasix-binaries)

export WASIXCC_WASM_EXCEPTIONS=yes
export WASIXCC_PIC=yes
export CC=wasixcc
export AR=wasixar
export CXX=wasix++
export NM=wasixnm
export RANLIB=wasixranlib
export WASIXCC_COMPILER_FLAGS="-I$DEPS_DIR/include/icu"
export WASIXCC_LINKER_FLAGS="-L$(wasixcc --print-sysroot)/lib/wasm32-wasi"

WASIXCC_RUN_WASM_OPT=no \
  ./configure \
  --host=wasm32-wasi \
  --enable-static --disable-shared \
  --all \
  --disable-readline \
  --with-icu-ldflags="-L$DEPS_DIR/lib -licudata -licui18n -licuio -licutu -licuuc" \
  --with-icu-cflags="-I$DEPS_DIR/include/icu"

# sqlite is mostly just one giant C file, no point in a parallel build
make libsqlite3.a