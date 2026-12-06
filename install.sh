#!/usr/bin/env bash
# Usage: ./install.sh [skills_dir]     default: ~/.claude/skills
#   SKIP_PLUGINS=1 ./install.sh        copy skills only (other agents, no claude CLI)
set -euo pipefail
cd "$(dirname "$0")"

DEST="${1:-$HOME/.claude/skills}"
mkdir -p "$DEST"
cp -r skills/. "$DEST/"   # overwrites same-name skills with repo version
echo "skills: $(ls skills | wc -l | tr -d ' ') -> $DEST"

# skills without a redistribution license: shallow-clone creator repo, copy folder
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
grep -vE '^\s*(#|$)' upstream.txt | tr -d '\r' | while read -r url path; do
  dir="$TMP/$(echo "$url" | sed 's#[^A-Za-z0-9]#_#g')"
  [ -d "$dir" ] || git clone -q --depth 1 "$url" "$dir" </dev/null || { echo "warn: clone $url"; continue; }
  cp -r "$dir/$path" "$DEST/" || echo "warn: $url $path"
done
echo "upstream skills: $(grep -cvE '^\s*(#|$)' upstream.txt) -> $DEST"

if [ "${SKIP_PLUGINS:-0}" = 1 ]; then exit 0; fi
if ! command -v claude >/dev/null 2>&1; then
  echo "claude CLI not found: plugins skipped (see plugins.txt)"; exit 0
fi
grep -vE '^\s*(#|$)' plugins.txt | tr -d '\r' | while read -r kind arg; do
  case "$kind" in
    marketplace) claude plugin marketplace add "$arg" </dev/null || echo "warn: marketplace $arg" ;;
    plugin)      claude plugin install "$arg" </dev/null || echo "warn: plugin $arg" ;;
  esac
done
