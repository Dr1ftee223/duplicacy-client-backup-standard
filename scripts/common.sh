#!/bin/sh
set -eu
require_env() {
  name="$1"
  eval "value=\${$name:-}"
  if [ -z "$value" ]; then
    echo "Missing required env: $name" >&2
    exit 1
  fi
}
require_duplicacy_env() {
  require_env DUPLICACY_STORAGE_URL
  require_env DUPLICACY_SNAPSHOT_ID
  require_env DUPLICACY_WORK_DIR
  require_env DUPLICACY_REPOSITORY_PATH
  require_env DUPLICACY_PASSWORD
  require_env DUPLICACY_S3_ID
  require_env DUPLICACY_S3_SECRET
}
prepare_work_dir() {
  require_duplicacy_env
  mkdir -p "$DUPLICACY_WORK_DIR"
  cd "$DUPLICACY_WORK_DIR"
}
install_filters() {
  if [ -n "${DUPLICACY_FILTERS_FILE:-}" ] && [ -f "$DUPLICACY_FILTERS_FILE" ]; then
    mkdir -p "$DUPLICACY_WORK_DIR/.duplicacy"
    cp "$DUPLICACY_FILTERS_FILE" "$DUPLICACY_WORK_DIR/.duplicacy/filters"
  fi
}
latest_revision() {
  duplicacy -background list -id "$DUPLICACY_SNAPSHOT_ID" | awk '/^Snapshot / {rev=$4} END {gsub(":", "", rev); print rev}'
}
