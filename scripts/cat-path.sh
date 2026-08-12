#!/bin/sh
set -eu
. ./scripts/common.sh
if [ "$#" -ne 1 ]; then
  echo "Usage: ./scripts/cat-path.sh <path>" >&2
  exit 2
fi
prepare_work_dir
rev=$(latest_revision)
test -n "$rev"
duplicacy -background cat -r "$rev" "$1"
