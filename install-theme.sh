#!/bin/sh
set -eu

SOURCE_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)/themes/nova-iiSU"
TARGET_ROOT="${NOVA_USERDATA:-/userdata}"
THEME_DIR="$TARGET_ROOT/themes/nova-iiSU"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "NovaOS theme folder not found: $SOURCE_DIR" >&2
  exit 1
fi

if [ ! -d "$TARGET_ROOT" ]; then
  echo "Could not find $TARGET_ROOT. On this firmware, locate the userdata mount and run:" >&2
  echo "  NOVA_USERDATA=/your/userdata/path $0" >&2
  exit 1
fi

mkdir -p "$TARGET_ROOT/themes"
rm -rf "$THEME_DIR"
cp -R "$SOURCE_DIR" "$THEME_DIR"
chmod -R a+rX "$THEME_DIR"

echo "Nova iiSU theme installed at $THEME_DIR"
echo "Now select 'Nova iiSU' in EmulationStation's theme settings and restart the frontend."
