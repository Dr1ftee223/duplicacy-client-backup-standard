#!/bin/sh
set -eu
. ./scripts/common.sh
prepare_work_dir
duplicacy -background list
