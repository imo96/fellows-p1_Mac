#!/bin/bash
# Usage:  bash modernize_logo.sh [ロゴ.png]
# Saves the redesigned SVG next to the PNG (same name, .svg extension).
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="$1"
if [ -z "$SRC" ]; then
    shopt -s nullglob
    PNGS=( *.png )
    if [ ${#PNGS[@]} -ne 1 ]; then
        echo "Please specify the PNG file, e.g. bash modernize_logo.sh ロゴ.png" >&2; exit 1
    fi
    SRC="${PNGS[0]}"
fi
if [ ! -f "$SRC" ]; then echo "File not found: $SRC" >&2; exit 1; fi
SRC="$(cd "$(dirname "$SRC")" && pwd)/$(basename "$SRC")"
OUT="${SRC%.*}.svg"
PROMPT="$(cat "$SCRIPT_DIR/prompt.md")"

# Work in a temp folder with ASCII file names to avoid encoding problems.
WORK="$(mktemp -d "${TMPDIR:-/tmp}/logo_XXXXXX")"
trap 'rm -rf "$WORK"' EXIT
cp "$SRC" "$WORK/input.png"
cd "$WORK"
claude -p "$PROMPT" --allowedTools "Read,Write" --permission-mode acceptEdits
if [ ! -f output.svg ]; then echo "output.svg was not generated" >&2; exit 1; fi
cp -f output.svg "$OUT"
echo "Saved: $OUT"
