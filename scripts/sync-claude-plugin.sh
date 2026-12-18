#!/usr/bin/env bash
# Copies the shared plugin files from the repository root into claude-plugin/.
#
# The Claude plugin directory accepts only Markdown, text, JSON, YAML, and
# images from the submitted folder, allows at most 512 files, and does not
# follow symbolic links. claude-plugin/ therefore holds real copies of the
# root skills/, commands/, LICENSE, mcp.json, and icon. Skill evals and
# tile.json files are left out because plugins do not use them at runtime.
#
# The directory also limits the text in a plugin to 500 KiB unless the
# organization is Verified. The use-case skills in claude_excluded_skills are
# left out to stay under that limit. The Cursor plugin still reads them from
# the root skills/ folder.
#
# The directory refuses a new plugin whose text names an image file, because
# the icon is the only image it accepts. Sample URLs in the copied skills
# therefore lose their image extension. The root skills/ folder keeps them.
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

claude_excluded_skills=(
  pubnub-live-auctions
  pubnub-live-betting-casino
  pubnub-live-sport-updates
  pubnub-live-stock-quote-updates
  pubnub-live-voting
  pubnub-multiplayer-gaming
  pubnub-order-delivery-driver
  pubnub-telemedicine
)

sync_into() {
  local dest="$1"
  local skill
  local skill_excludes=()

  for skill in "${claude_excluded_skills[@]}"; do
    skill_excludes+=(--exclude "/${skill}/")
  done

  mkdir -p "${dest}/.claude-plugin"
  rsync -a --delete --exclude 'evals/' --exclude 'tile.json' --exclude '.DS_Store' \
    "${skill_excludes[@]}" "${root}/skills/" "${dest}/skills/"
  # rsync --delete skips excluded paths, so a copy made before a skill was
  # excluded would stay in place and still pass --check.
  for skill in "${claude_excluded_skills[@]}"; do
    rm -rf "${dest}/skills/${skill}"
  done
  find "${dest}/skills" -type f -name '*.md' -exec \
    perl -pi -e 's{(https?://[^\s\x27"`<>)]+)\.(?:png|jpe?g|gif|webp|svg)\b}{$1}gi' {} +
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
