#!/bin/sh
set -eu
die(){ ev=$1; shift; for msg in "$@"; do echo "${msg}"; done; exit "${ev}"; }
[ -x icont/build.sh ] || die 1 "Error, wrong directory, icont/build.sh not found."
[ -x runtime/build.sh ] || die 1 "Error, wrong directory, runtime/build.sh not found."
mkdir -pv bin
set -x
(cd icont && ./build.sh)
(cd runtime && ./build.sh)
set +x
set --
set -- "$@" icont/icont
set -- "$@" runtime/iconx
cp -afv "$@" bin/
rm -f bin/icon
ln -s icont bin/icon
echo all done
