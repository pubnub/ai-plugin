#!/usr/bin/env bash
# Copies the shared plugin files from the repository root into claude-plugin/.
#
# The Claude plugin directory accepts only Markdown, text, JSON, YAML, and
# images from the submitted folder, allows at most 512 files, and does not
# follow symbolic links. claude-plugin/ therefore holds real copies of the
# root skills/, commands/, LICENSE, mcp.json, and icon. Skill evals and
# tile.json files are left out because plugins do not use them at runtime.
#
# claude-plugin/.claude-plugin/plugin.json and claude-plugin/README.md are
# maintained by hand and are not touched by this script.
#
# Usage:
#   scripts/sync-claude-plugin.sh          Update claude-plugin/.
#   scripts/sync-claude-plugin.sh --check  Fail if claude-plugin/ is out of date.

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="${root}/claude-plugin"

sync_into() {
  local dest="$1"

  mkdir -p "${dest}/.claude-plugin"
  rsync -a --delete --exclude 'evals/' --exclude 'tile.json' --exclude '.DS_Store' \
    "${root}/skills/" "${dest}/skills/"
  rsync -a --delete --exclude '.DS_Store' \
    "${root}/commands/" "${dest}/commands/"
  cp "${root}/LICENSE" "${dest}/LICENSE"
  cp "${root}/mcp.json" "${dest}/.mcp.json"
  cp "${root}/assets/pubnub-logo.png" "${dest}/.claude-plugin/icon.png"
}

if [[ "${1:-}" == "--check" ]]; then
  scratch="$(mktemp -d)"
  trap 'rm -rf "${scratch}"' EXIT

  rsync -a "${target}/" "${scratch}/"
  sync_into "${scratch}"

  if ! diff -r "${target}" "${scratch}"; then
    echo "claude-plugin/ is out of date. Run scripts/sync-claude-plugin.sh and commit the result." >&2
    exit 1
  fi
  echo "claude-plugin/ is up to date."
else
  sync_into "${target}"
  echo "Synced shared files into claude-plugin/."
fi
