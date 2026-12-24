#!/usr/bin/env bash
# Copies the gliss skill from a gliss-client checkout, as its origin/main has it, without the test cases.
# Usage: scripts/sync-skill.sh ../gliss-client
set -euo pipefail
src="${1:?usage: scripts/sync-skill.sh <gliss-client checkout>}"
dest="$(cd "$(dirname "$0")/.." && pwd)/plugins/gliss/skills"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
git -C "$src" fetch -q origin main
git -C "$src" archive origin/main skills/gliss | tar -x -C "$work"
rm -rf "$work/skills/gliss/evals"
test -s "$work/skills/gliss/SKILL.md"
rm -rf "$dest/gliss"
cp -R "$work/skills/gliss" "$dest/gliss"
