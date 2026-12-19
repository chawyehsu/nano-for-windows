#!/bin/bash
set -euo pipefail

project_root="$(dirname "${BASH_SOURCE[0]}")/../"

pushd "$project_root" > /dev/null

if [[ -f Makefile ]]; then
    echo "Makefile already exists. Skipping configuration."
    exit 0
fi

ostype="$(uname -s)"
# convert backslashes to forward slashes for MSYS2
# shellcheck disable=SC1003
LIBRARY_PREFIX="$(echo "${PIXI_PROJECT_ROOT}/.pixi/envs/sysroot/Library" | tr '\\' '/')"

export LDFLAGS="${LDFLAGS:-} -L$LIBRARY_PREFIX/lib -static"
# `-I$LIBRARY_PREFIX/include/pdcurses` is needed because nano includes <term.h>,
export NCURSESW_CFLAGS="-I$LIBRARY_PREFIX/include -I$LIBRARY_PREFIX/include/pdcurses -DPDC_NCMOUSE -DPDC_FORCE_UTF8"
export NCURSESW_LIBS="-lpdcurses -lwinmm"
export HOST=x86_64-w64-mingw32

if [[ "${ostype}" =~ MSYS_NT-* ]]; then
    export BUILD=x86_64-w64-mingw32
elif [[ "${ostype}" =~ Linux ]]; then
    export BUILD=x86_64-conda-linux-gnu
else
    echo "unsupported build host"
    exit 1
fi

./configure \
    --build="${BUILD}" \
    --host="${HOST}" \
    --disable-dependency-tracking \
    --enable-utf8 \
    --disable-nls

popd > /dev/null
