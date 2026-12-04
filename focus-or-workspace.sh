#!/bin/bash
set -eu

cli=/opt/homebrew/bin/aerospace
direction=${1:?expected a direction}
case "$direction" in
    left|right|up|down) ;;
    *) exit 2 ;;
esac

operation=${2:-focus}
case "$operation" in
    focus)
        if "$cli" focus "$direction" --boundaries workspace --boundaries-action fail; then
            exit 0
        fi
        ;;
    move) ;;
    *) exit 2 ;;
esac

current=$("$cli" list-workspaces --focused)
case "$current:$direction" in
    left:left|right:right|up:up|down:down) exit 0 ;; # Already at the outer edge.
    left:right|right:left|up:down|down:up) target=center ;;
    center:*|left:*|right:*|up:*|down:*) target=$direction ;;
    *) exit 0 ;; # Not a workspace in the cross.
esac

case "$operation" in
    focus) exec "$cli" workspace "$target" ;;
    move) exec "$cli" move-node-to-workspace "$target" ;;
esac
