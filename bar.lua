local colors = require("colors")
local width, margin, inset = 46, 8, 160
local auto_hide_seconds = 8

sbar.bar({
  position = "left",
  height = width,
  margin = margin,
  hidden = "off",
  x_offset = 0,
  y_offset = inset,
  corner_radius = 12,
  blur_radius = 30,
  color = colors.ref.bg,
  border_color = colors.ref.border,
  border_width = 1,
  padding_left = 12,
  padding_right = 12,
  -- Float above app windows without covering their menus or system overlays.
  topmost = "window",
  sticky = "on",
  -- Keep the narrow rail available in fullscreen Spaces too.
  show_in_fullscreen = "on",
  shadow = "off",
  font_smoothing = "on",
})

local config_dir = os.getenv("CONFIG_DIR") or (os.getenv("HOME") .. "/.config/sketchybar")
local start, load_error = package.loadlib(config_dir .. "/helpers/bin/autohide.so", "start_autohide")
local function update_padding(hidden)
  local padding = hidden and margin or (width + 2 * margin)
  sbar.exec("/opt/homebrew/bin/yabai -m config left_padding " .. padding)
end

-- A reload starts with the rail visible, even if it was previously hidden.
update_padding(false)
if start then
  sbar.add("event", "rail_visibility")
  -- Only rail hover and Space changes reset this timer; general input does not.
  local reveal = start(auto_hide_seconds, margin + width, inset, margin)
  local watcher = sbar.add("item", "autohide_watcher", { drawing = false, updates = true })
  watcher:subscribe("space_change", reveal)
  watcher:subscribe("rail_visibility", function(env)
    update_padding(env.HIDDEN == "on")
  end)
else
  io.stderr:write("SketchyBar auto-hide unavailable: ", load_error, "\n")
end
