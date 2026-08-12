#!/bin/sh
set -eu
. ./scripts/common.sh
prepare_work_dir
rev=$(latest_revision)
test -n "$rev"
mkdir -p /workspace/tmp/restore/latest
cd /workspace/tmp/restore/latest
duplicacy -background -pref-dir "$DUPLICACY_WORK_DIR/.duplicacy" restore -r "$rev" -overwrite -ignore-owner
