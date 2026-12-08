#!/bin/sh
set -eu

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
case ${XDG_DATA_HOME:-} in
  /*) data_home=$XDG_DATA_HOME ;;
  *) data_home=$HOME/.local/share ;;
esac

app_id=io.github.z3lab.skytiles
app_dir=$data_home/$app_id
icon_dir=$data_home/icons/hicolor/scalable/apps
desktop_dir=$data_home/applications

install -d -- "$app_dir" "$icon_dir" "$desktop_dir"
install -m 755 -- "$source_dir/SkyTiles" "$app_dir/SkyTiles"
install -m 644 -- "$source_dir/skytiles.svg" "$icon_dir/$app_id.svg"

# Exec quoting follows desktop-entry escaping rules, including a literal percent.
executable=$(printf '%s' "$app_dir/SkyTiles" | sed \
  -e 's/\\/\\\\\\\\/g' -e 's/["`$]/\\\\&/g' -e 's/%/%%/g')
{
  cat <<'ENTRY'
[Desktop Entry]
Type=Application
Name=SkyTiles
Name[zh_CN]=SkyTiles · 司图
Comment=Browse georeferenced aerial photos
Comment[zh_CN]=在三维地球上浏览航测影像
Icon=io.github.z3lab.skytiles
Terminal=false
Categories=Graphics;
ENTRY
  printf 'Exec="%s"\n' "$executable"
} > "$desktop_dir/$app_id.desktop"

printf '%s\n' 'SkyTiles is now available in your application menu.'
