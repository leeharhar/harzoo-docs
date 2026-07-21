#!/usr/bin/env bash
# Sync profiles/tools/skills from harzoo/harzoo_user/config/ into harzoo-resources/.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
HARZOO_REPO="${HARZOO_REPO:-https://github.com/leeharhar/harzoo.git}"
TMP="$(mktemp -d)"

cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT

git clone --depth 1 "$HARZOO_REPO" "$TMP/harzoo"

for subdir in profiles tools skills; do
  mkdir -p "$ROOT/harzoo-resources/$subdir"
  rsync -a --delete "$TMP/harzoo/harzoo_user/config/$subdir/" "$ROOT/harzoo-resources/$subdir/"
done

echo "Synced harzoo-resources from $HARZOO_REPO"
