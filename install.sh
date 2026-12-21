#!/bin/sh
# Copies the configs into place. Existing files are backed up with a .bak suffix first.
set -eu
here=$(cd "$(dirname "$0")" && pwd)

# Copy one file, saving a differing existing file as .bak first.
put() {
  mkdir -p "$(dirname "$2")"
  [ -f "$2" ] && ! cmp -s "$1" "$2" && cp "$2" "$2.bak"
  cp "$1" "$2"
}

dest="$HOME/.config/herdr"
for f in config.toml broadcast.sh; do
  put "$here/herdr/$f" "$dest/$f"
done
chmod +x "$dest/broadcast.sh"
echo "herdr config installed in $dest"

if [ "$(uname)" = Darwin ]; then
  ghostty="$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
else
  ghostty="$HOME/.config/ghostty/config"
fi
put "$here/ghostty/config.ghostty" "$ghostty"
echo "Ghostty config installed in $ghostty (restart Ghostty)"
