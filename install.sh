#!/bin/sh
set -eu
DIR=$(cd "$(dirname "$0")" && pwd)
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP=$(date +%Y%m%d%H%M%S)

link() {
  src="$DIR/$1"
  dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ]; then
    rm "$dst"
  elif [ -e "$dst" ]; then
    mv "$dst" "$dst.bak-$STAMP"
    echo "backup: $dst.bak-$STAMP"
  fi
  ln -s "$src" "$dst"
  echo "link: $dst -> $src"
}

link nvim "$CONFIG/nvim"
link ghostty "$CONFIG/ghostty"
link claude/statusline.sh "$HOME/.claude/statusline.sh"
link claude/themes/solarized-osaka.json "$HOME/.claude/themes/solarized-osaka.json"

SETTINGS="$HOME/.claude/settings.json"
[ -f "$SETTINGS" ] || echo '{}' > "$SETTINGS"
tmp=$(mktemp)
jq '.statusLine = {"type": "command", "command": "~/.claude/statusline.sh", "padding": 0} | .theme = "custom:solarized-osaka"' "$SETTINGS" > "$tmp"
mv "$tmp" "$SETTINGS"
echo "settings: statusLine e theme em $SETTINGS"

if [ "$(uname)" = "Darwin" ]; then
  APP="$HOME/Library/Application Support/com.mitchellh.ghostty/config"
  if [ -e "$APP" ] && [ ! -L "$APP" ]; then
    mv "$APP" "$APP.bak-$STAMP"
    echo "backup: $APP.bak-$STAMP"
  fi
fi
