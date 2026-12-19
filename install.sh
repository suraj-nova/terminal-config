#!/bin/sh
# Copies the configs into place. Existing files are backed up with a .bak suffix first.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
dest="$HOME/.config/herdr"
mkdir -p "$dest"
for f in config.toml broadcast.sh; do
  [ -f "$dest/$f" ] && ! cmp -s "$here/herdr/$f" "$dest/$f" && cp "$dest/$f" "$dest/$f.bak"
  cp "$here/herdr/$f" "$dest/$f"
done
chmod +x "$dest/broadcast.sh"
echo "herdr config installed in $dest"
