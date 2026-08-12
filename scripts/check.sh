#!/bin/sh
set -eu
. ./scripts/common.sh
prepare_work_dir
duplicacy -background check -a -chunks -threads "${DUPLICACY_THREADS:-4}"
