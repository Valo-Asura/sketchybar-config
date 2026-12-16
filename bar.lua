local colors = require("colors")
local width, margin, inset = 46, 8, 160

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
