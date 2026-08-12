#!/bin/sh
set -eu
. ./scripts/common.sh
prepare_work_dir
duplicacy -background prune -keep 1:7 -keep 7:30 -keep 30:365 -a
