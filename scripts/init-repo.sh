#!/bin/sh
set -eu
. ./scripts/common.sh
prepare_work_dir
if [ -f .duplicacy/preferences ]; then
  if duplicacy -background list >/dev/null 2>&1; then
    echo "Duplicacy repository already initialized: $DUPLICACY_WORK_DIR"
    install_filters
    exit 0
  fi
  echo "Duplicacy preferences exist but storage is not initialized; recreating workdir"
  cd /workspace
  rm -rf "$DUPLICACY_WORK_DIR"
  mkdir -p "$DUPLICACY_WORK_DIR"
  cd "$DUPLICACY_WORK_DIR"
fi
duplicacy -background init -encrypt -repository "$DUPLICACY_REPOSITORY_PATH" "$DUPLICACY_SNAPSHOT_ID" "$DUPLICACY_STORAGE_URL"
install_filters
