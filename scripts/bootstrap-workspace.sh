#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PARENT_DIR="$(cd "$ROOT_DIR/.." && pwd)"
HARNESS_TARGET="$PARENT_DIR/tools/agent-harness-kit"
ENGINEERING_TARGET="$PARENT_DIR/engineering-os-v1"

# Fallback to already-present local refs when this workspace contains full checkouts
# instead of symlinks to sibling repositories.
if [ -d "$ROOT_DIR/refs/engineering-os-v1/.git" ] || [ -f "$ROOT_DIR/refs/engineering-os-v1/README.md" ]; then
  ENGINEERING_TARGET="$ROOT_DIR/refs/engineering-os-v1"
fi
if [ -d "$ROOT_DIR/refs/agent-harness-kit/.git" ] || [ -f "$ROOT_DIR/refs/agent-harness-kit/README.md" ]; then
  HARNESS_TARGET="$ROOT_DIR/refs/agent-harness-kit"
fi

link_if_possible() {
  local source_path="$1"
  local link_path="$2"

  if [ ! -e "$source_path" ]; then
    echo "skip: missing source $source_path"
    return 0
  fi

  if [ -L "$link_path" ]; then
    local current
    current="$(readlink "$link_path")"
    if [ "$current" = "$source_path" ]; then
      echo "ok: $link_path -> $source_path"
      return 0
    fi
    echo "skip: $link_path already points to $current"
    return 0
  fi

  if [ -e "$link_path" ]; then
    echo "skip: existing path at $link_path"
    return 0
  fi

  ln -s "$source_path" "$link_path"
  echo "linked: $link_path -> $source_path"
}

mkdir -p "$ROOT_DIR/refs"

cd "$ROOT_DIR"
link_if_possible "$ENGINEERING_TARGET" "$ROOT_DIR/refs/engineering-os-v1"
link_if_possible "$HARNESS_TARGET" "$ROOT_DIR/refs/agent-harness-kit"
link_if_possible "$HARNESS_TARGET/.agents" "$ROOT_DIR/.agents"

echo "bootstrap complete"
