local vars = require("variables")

-- Default opacity for all windows except fullscreen
-- hl.window_rule({ match = { fullscreen = false }, opacity = vars.windowOpacity .. " override" })

-- Center floating windows, except xwayland ones (xwayland popups count as windows)
hl.window_rule({ match = { float = true, xwayland = false }, center = true })

-- Fix some dragging issues with XWayland
hl.window_rule({
  name     = "fix-xwayland-drags",
  match    = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
  no_focus = true,
})

local suppressMaximizeRule = hl.window_rule({
  -- Ignore maximize requests from all apps. You'll probably like this.
  name  = "suppress-maximize-events",
  match = { class = ".*" },

  suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)



hl.window_rule({
  -- No inactive border on Vesktop. Transparent rather than border_size = 0 so the
  -- window doesn't shift when focus changes; the active border stays as is, since
  -- the rule only matches while unfocused. Two colors set active and inactive;
  -- a single color would only set the active one
  name         = "vesktop-no-inactive-border",
  match        = { class = "^vesktop$", focus = false },
  border_color = "rgba(00000000) rgba(00000000)",
})

hl.window_rule({
  -- No shadow or blur on Vesktop, focused or not: its see-through theme shows the
  -- desktop behind it unblurred
  name      = "vesktop-no-shadow-blur",
  match     = { class = "^vesktop$" },
  no_shadow = true,
  no_blur   = true,
})

hl.layer_rule({
  -- The qs shell's shade (the sleep fade and the idle dim) darkens every screen itself;
  -- Hyprland's slide-in for new layers would turn that into a wipe
  name    = "qs-shade-no-anim",
  match   = { namespace = "^quickshell:shade$" },
  no_anim = true,
})
