local vars = require("variables")

-- Themes
hl.env("QT_QPA_PLATFORMTHEME", "qtengine")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("XCURSOR_THEME", vars.cursorTheme)
hl.env("XCURSOR_SIZE", vars.cursorSize)

-- Toolkit backends
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland,x11,windows")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- Quickshell: run from the real files behind the stow links. Its hot reload misses editor
-- saves (write to a temp file, then rename) made through per-file symlinks. Resolved from the
-- link so the dotfiles path stays free; skipped when the qs module isn't stowed.
local qsLink = os.getenv("HOME") .. "/.config/quickshell/shell.qml"
local qsShell = io.popen("readlink -e '" .. qsLink .. "'"):read("*l")
if qsShell then
  hl.env("QS_CONFIG_PATH", qsShell:match("(.*)/"))
end

-- XDG specifications
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- NVIDIA G-Sync / VRR
hl.env("__GL_GSYNC_ALLOWED", "1")
hl.env("__GL_VRR_ALLOWED", "1")
