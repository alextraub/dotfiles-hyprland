#!/bin/sh
# Hyprland: the config's wal.lua reads the qs shell's colors.json for the window borders,
# shadow and group bar when the config loads, so reload it. qs's hook (00-quickshell.sh)
# sorts first, so the file is already updated by now.
[ -n "$HYPRLAND_INSTANCE_SIGNATURE" ] && hyprctl reload >/dev/null
exit 0
