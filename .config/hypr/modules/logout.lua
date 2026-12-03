-- Logging out, through the qs shell (`qs ipc call session logout`): it asks every window to
-- close, fades the screens to black once they have all gone, and exits Hyprland. If an app
-- answers with a window of its own (save changes?) or won't close, the shell calls the logout
-- off and leaves the submap below.
--
-- While a logout runs, Hyprland sits in a submap of its own, so no other keybind can fire
-- (SUPER + E, the file manager, is one slip of SHIFT away from SUPER + SHIFT + E). Keys still
-- reach the apps, so a question one of them asks can be answered. Animations are off for as
-- long as it lasts, so the windows closing and the tiles around them don't slide about.
--
-- Without the shell running, hyprshutdown does the logout instead, as plain as it comes.

local vars = require("variables")

local SUBMAP = "logout"

local M = {}

-- Hyprland only registers a submap that has a bind, so it holds the logout keys themselves,
-- doing nothing: pressing them again mid-logout changes nothing either
hl.define_submap(SUBMAP, function()
  local keys = type(vars.kbLogout) == "string" and { vars.kbLogout } or vars.kbLogout
  for _, key in ipairs(keys) do hl.bind(key, hl.dsp.no_op()) end
end)

-- The user's animations.enabled from before the logout began, or nil when none is running
local animations = nil

hl.on("keybinds.submap", function(name)
  if name == SUBMAP then
    if animations == nil then animations = hl.get_config("animations.enabled") end
    hl.config({ animations = { enabled = false } })
  elseif animations ~= nil then
    hl.config({ animations = { enabled = animations } })
    animations = nil
  end
end)

-- `qs ipc call` succeeds even when nothing answers, so look for one of the shell's replies
-- instead (started, running, locked; it leaves the submap itself when it won't log out)
local LOGOUT_CMD = [[
case "$(qs ipc call session logout 2>/dev/null)" in
  started|running|locked) exit ;;
esac
hyprctl dispatch 'hl.dsp.submap("reset")'
hyprshutdown
]]

M.logout = function()
  hl.dispatch(hl.dsp.submap(SUBMAP))
  hl.exec_cmd(LOGOUT_CMD)
end

return M
