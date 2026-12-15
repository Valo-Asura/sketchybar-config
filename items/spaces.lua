local colors = require("colors")

local spaces = {}
local visible_space_count = 3

for i = 1, visible_space_count do
  local space = sbar.add("item", "space." .. i, {
    position = "left",
    width = 34,
    align = "center",
    icon = {
      font = {
        family = "SF Pro",
        style = "Medium",
        size = 12.0
      },
      string = tostring(i),
      align = "center",
      width = 34,
      padding_left = 0,
      padding_right = 0,
      color = colors.ref.inactive_space,
      y_offset = 0,
    },
    label = { drawing = false },
    padding_right = 1,
    padding_left = 1,
    background = {
      drawing = true,
      color = 0x00000000,
      border_width = 0,
      height = 26,
      corner_radius = 8,
    },
  })

  spaces[i] = space

  space:subscribe("mouse.clicked", function()
    -- Use the same direct Space command as Option+number, even for empty Spaces.
    sbar.exec("/opt/homebrew/bin/yabai -m space --focus " .. i)
  end)
end

-- Subtle horizontal divider line below spaces
local spaces_divider = sbar.add("item", "spaces.divider", {
  position = "left",
  icon = { drawing = false },
  label = { drawing = false },
  background = {
    drawing = true,
    color = colors.ref.divider,
    height = 1,
    padding_left = 6,
    padding_right = 6,
  },
  padding_left = 10,
  padding_right = 0,
})

local active_index

local function set_space_active(index, is_active)
  local space = spaces[index]
  if not space then return end

  space:set({
    icon = {
      color = is_active and colors.ref.dark_charcoal or colors.ref.inactive_space,
      font = {
        family = "SF Pro",
        style = is_active and "Bold" or "Medium",
        size = 12.0,
      },
    },
    background = {
      drawing = true,
      color = is_active and colors.ref.cyan_active or 0x00000000,
    },
  })
end

local function update_spaces()
  sbar.exec("/opt/homebrew/bin/yabai -m query --spaces --space 2>/dev/null", function(output)
    local focused_index
    if type(output) == "table" then
      focused_index = tonumber(output.index)
    elseif type(output) == "string" then
      focused_index = tonumber(output:match('"index"%s*:%s*(%d+)'))
    end
    if not focused_index or focused_index == active_index then return end

    set_space_active(active_index, false)
    set_space_active(focused_index, true)
    active_index = focused_index
  end)
end

local watcher = sbar.add("item", "space_watcher", {
  drawing = false,
  update_freq = 10,
  updates = true,
})
watcher:subscribe({ "space_change", "display_change", "system_woke", "routine", "forced" }, update_spaces)

update_spaces()
