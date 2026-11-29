#!/usr/bin/env bash
# Installs opalith-typst as a local Typst package (@local/opalith:<version>)
# so any course folder can import it or be scaffolded via `typst init`.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERSION="$(grep -E '^version\s*=' "$REPO_DIR/typst.toml" | head -n1 | sed -E 's/.*"([^"]+)".*/\1/')"

if [[ "$OSTYPE" == "darwin"* ]]; then
  DATA_DIR="${XDG_DATA_HOME:-$HOME/Library/Application Support}"
else
  DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
fi

TARGET_DIR="$DATA_DIR/typst/packages/local/opalith"
TARGET_LINK="$TARGET_DIR/$VERSION"

mkdir -p "$TARGET_DIR"
rm -rf "$TARGET_LINK"
ln -s "$REPO_DIR" "$TARGET_LINK"

echo "Linked @local/opalith:$VERSION -> $REPO_DIR"
echo ""
echo "Start a new course project with:"
echo "  typst init @local/opalith:$VERSION my-course"
echo ""
echo "Or import directly in any existing .typ file:"
echo "  #import \"@local/opalith:$VERSION\": *"
