# SketchyBar Minimalist Vertical Dock

A sleek, frosted-glass vertical floating status bar for macOS powered by [SketchyBar](https://github.com/FelixKratz/SketchyBar) and integrated seamlessly with the [yabai](https://github.com/koekeishiya/yabai) tiling window manager.

<p align="center">
  <img src="demo.png" alt="SketchyBar Minimalist Vertical Dock" width="90" />
</p>

### Full Desktop Overview
<p align="center">
  <img src="desktop.png" alt="Desktop Setup with yabai" width="800" />
</p>

---

## Highlights & Features

- **Frosted Glass Floating Capsule (`position = "left"`)**:
  - Anchored on the left edge of the screen (`height = 46` width, `y_offset = 160`, `margin = 8`).
  - Dark translucent glass background (`0xc81c1a19`) with `blur_radius = 30`, `corner_radius = 12`, and a subtle 1px border (`0x28ffffff`).
  - 12px breathing room padding at the top and bottom pill caps.
- **Tiling Window Manager Synergy (`yabai` + `skhd` + `borders`)**:
  - 8-point screen padding and window gaps; app windows extend underneath the floating rail.
- **Auto-hiding floating rail**:
  - Hides after 8 seconds without rail hovering or a Space change; keyboard and mouse activity elsewhere does not reset the timer.
  - Reveals when the pointer enters the rail edge or when the active Space changes. The bar stays above app windows, remains stationary during Space transitions, and can appear in fullscreen Spaces without covering app menus.
  - Yabai keeps the same 8-point left edge whether the rail is visible or hidden, so the rail never reserves extra width.
- **Interactive Workspace Switcher (1–3 by default)**:
  - Inactive spaces: muted gray numerals (`0x77ffffff`).
  - Active space: centered rounded cyan rectangle (`34x26px`, `corner_radius = 8`, `#5de4f0`) with bold charcoal text (`#0b1215`).
  - Click a number or press Option+number to switch directly with Yabai; Shift+Option+number attempts to move the focused window and follow it.
- **Vertically Stacked Typography Clock**:
  - Centered typographic hierarchy:
    - **Hour**: Bold 18pt bright white (`#f5f5f5`)
    - **Minute**: Medium 18pt soft white (`#d4d4d8`)
    - **AM/PM**: Regular 10pt muted gray (`#9ca3af`)
    - **Day & Date**: Regular 9pt muted gray (`#71717a`)
- **Semantic System Statistics**:
  - Vertical icon-above-value layout with semantic color coding:
    - 􀊧 **Volume**: Soft ice-cyan (`#d6f4f7`)
    - 􀧓 **CPU Temperature**: Warm amber (`#e89e64`) reading live Apple Silicon SMC sensors via native C helper
    - 􀫦 **RAM Utilization**: Clean white (`#e5e7eb`)
    - ↑↓ **Network Speed**: Dim gray (`#7a7a80`)
    - 􀛨 **Battery**: Soft green (`#7ee081`) with dynamic amber (<30%) and red (<15%) state transitions

---

## Requirements & Fonts

- macOS 13+ (Apple Silicon supported)
- [SketchyBar](https://github.com/FelixKratz/SketchyBar)
- [yabai](https://github.com/koekeishiya/yabai) & [skhd](https://github.com/koekeishiya/skhd)
- [JankyBorders](https://github.com/FelixKratz/JankyBorders)
- Fonts:
  - **SF Pro** (Apple system font / SF Pro Display)
  - **JetBrainsMono Nerd Font** (for monospace numerals and icons)

---

## Installation & Setup

1. **Install Window Manager Stack**:
   ```bash
   brew tap koekeishiya/formulae
   brew tap felixkratz/formulae
   brew install sketchybar yabai skhd borders
   ```

2. **Clone Configuration**:
   ```bash
   git clone https://github.com/Valo-Asura/sketchybar-config.git ~/.config/sketchybar
   ```

3. **Build Helper Binaries** (for CPU load and network events):
   ```bash
   cd ~/.config/sketchybar/helpers && make
   ```

4. **Start Services**:
   ```bash
   sketchybar --reload
   yabai --start-service
   skhd --start-service
   brew services start borders
   ```

The focused-window move shortcut depends on macOS permitting Yabai's per-window Space move. On macOS 27.3 with SIP enabled, WindowManager may reject that operation even though Yabai exits successfully; the helper verifies the destination and reports that failure instead of restarting Yabai.

---

## License

MIT
