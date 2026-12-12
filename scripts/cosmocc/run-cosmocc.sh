#!/bin/bash
# Keep the POSIX environment private to the compiler process.
set -e
tool=$1
shift
case "$tool" in
  cosmocc|cosmoc++|cosmoar|cosmoranlib|cosmoinstall|cosmoaddr2line) ;;
  *) printf 'Unknown cosmocc tool: %s\n' "$tool" >&2; exit 2 ;;
esac
root=$(cd -- "$(dirname -- "$0")" && pwd -P)
export PATH="/usr/bin:$root/bin:$PATH"
# Cosmopolitan understands /c/... paths; do not let MSYS rewrite compiler flags.
export MSYS2_ARG_CONV_EXCL='*'
# MSYS /tmp and Cosmopolitan /tmp need not name the same Windows directory.
if [ -n "${TEMP:-}" ]; then
  TMPDIR=$(cygpath -u "$TEMP")
else
  TMPDIR=$(cygpath -u "$TMP")
fi
export TMPDIR
case "$root:$PWD:$TMPDIR" in
  *" "*) printf 'cosmocc requires installation, working and temporary paths without spaces.\n' >&2; exit 2 ;;
esac
exec /usr/bin/bash "$root/bin/$tool" "$@"

