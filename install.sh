#!/usr/bin/env bash
# Installs pkgnotes to ${PREFIX:-~/.local}/bin. Needs python3. Use --uninstall to remove.
set -euo pipefail

REPO="xyzen-x/pkgnotes"
BIN_DIR="${PREFIX:-$HOME/.local}/bin"
TARGET="$BIN_DIR/pkgnotes"

case "$(uname -s)" in
  Linux|Darwin) ;;
  *) echo "pkgnotes: unsupported OS $(uname -s) (Linux/macOS only)" >&2; exit 1 ;;
esac

if [ "${1:-}" = "--uninstall" ]; then
  rm -f "$TARGET"; echo "Removed $TARGET (notes in ~/.local/share/pkgnotes are kept)"; exit 0
fi

command -v python3 >/dev/null || { echo "pkgnotes: python3 is required" >&2; exit 1; }
mkdir -p "$BIN_DIR"
curl -fsSL "https://github.com/$REPO/releases/latest/download/pkgnotes" -o "$TARGET.tmp"
chmod +x "$TARGET.tmp"; mv "$TARGET.tmp" "$TARGET"
echo "Installed $TARGET"
case ":$PATH:" in *":$BIN_DIR:"*) ;; *) echo "Warning: $BIN_DIR is not on your PATH" >&2 ;; esac
