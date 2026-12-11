#!/bin/bash
# Only arrange the saved two-window layout. Leave other combinations alone.
set -eu
as=/opt/homebrew/bin/aerospace
windows=$("$as" list-windows --workspace center --format '%{app-bundle-id} %{window-id}')
[[ $(wc -l <<< "$windows") -eq 2 ]] || exit 0
chrome=$(awk '$1 == "com.google.Chrome" {print $2}' <<< "$windows")
rex=$(awk '$1 == "com.superlogical.rex" {print $2}' <<< "$windows")
[[ -n "$chrome" && -n "$rex" ]] || exit 0
"$as" layout --workspace center --root h_tiles
# Without --wrap-around this is a no-op if Chrome is already on the left.
"$as" swap --window-id "$chrome" left || :
"$as" balance-sizes --workspace center
