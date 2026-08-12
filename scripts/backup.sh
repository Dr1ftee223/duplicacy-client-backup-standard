#!/bin/sh
set -eu
. ./scripts/common.sh
prepare_work_dir
install_filters
duplicacy -background backup -stats -threads "${DUPLICACY_THREADS:-4}" -t manual-test
