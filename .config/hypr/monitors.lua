-- Scale, resolution and arrangement are set from the monitor panel in the top
-- bar, as are refresh rate and rotation, and saved for each monitor in
-- ~/.local/state/omarchy/monitors/settings. This file is for what the panel
-- doesn't cover, and it loads after Omarchy's defaults. A choice made in the
-- panel still wins for that monitor, unless the panel's choices are switched
-- off below.
--
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

-- Ignore the monitor panel's saved choices, so this file alone sets every
-- monitor, such as to keep the same setup in your dotfiles across machines.
-- The panel's changes then last only until Hyprland reloads. With the panel
-- off, match a monitor by its description rather than the port it's in:
-- hl.monitor({ output = "desc:Dell Inc. DELL U2723QE", mode = "preferred", position = "auto", scale = 1.5 })
-- omarchy_monitor_panel_settings = false

-- Scale every monitor without a choice of its own (Omarchy picks "auto").
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })

-- GTK and XWayland scale, a whole number (Omarchy sets 2 until a scale is
-- chosen in the panel, then follows the lowest monitor scale).
-- hl.env("GDK_SCALE", "1")

-- Keep a monitor off, such as the phantom output an Apple 6K XDR can show.
-- hl.monitor({ output = "DP-3", disabled = true })

-- Run a mode the panel doesn't offer: a resolution below 1080p or of another
-- shape, a fast rate at a resolution other than the current one, or a scale
-- outside its presets.
-- hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "auto", scale = 1.5 })

-- 10-bit color.
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, bitdepth = 10 })

-- Variable refresh rate (0 = off, 1 = always, 2 = fullscreen only, 3 = fullscreen games/video).
-- hl.config({ misc = { vrr = 2 } })

-- Kept from your earlier monitors.lua, which is saved as monitors.lua.bak.1797026024.
local omarchy_monitor_scale = 1

-- GDK_SCALE=2 with GDK_DPI_SCALE=0.75 nets an effective 1.5x (matching DP-1's
-- scale below) but renders GTK3/non-fractional-scale-aware app buffers at 2x
-- pixel density, so Hyprland downsamples them to fit the screen instead of
-- upsampling a 1x buffer — downsampling looks sharp, upsampling looked
-- blurry. GDK_SCALE must stay an integer; GDK_DPI_SCALE carries the fraction.
hl.env("GDK_DPI_SCALE", "0.75")
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })

-- Main monitor: AOC U32G3X (4K @ 32"), at the origin. Scaled 1.5x: at
-- scale=1 this panel is ~139 PPI, making the bar/UI physically tiny;
-- 1.5x brings it to ~93 PPI, close to a normal desktop density. Logical
-- size becomes 3840/1.5 x 2160/1.5 = 2560x1440 — other monitors position
-- against that logical size, not the raw 3840x2160 pixels.
-- 144Hz: went to "No signal" on 2026-09-28 (120Hz flickered, DP link at its
-- bandwidth limit) and ran at 60 until it worked again on 2026-10-25 with no
-- hardware change — intermittent. If "No signal" returns, fall back to @60.
hl.monitor({ output = "DP-1", mode = "3840x2160@144", position = "0x0", scale = 1.5 })
-- Secondary: Samsung C27F390, to the right of the AOC (logical width 2560px
-- at the AOC's 1.5x scale). Bottom-aligned with the AOC (1440 - 1080 = 360)
-- so the mouse can cross from the bottom of the main monitor onto the Samsung.
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "2560x360", scale = 1 })

-- Back to Omarchy's default: force_zero_scaling = true tells XWayland
-- clients the DP-1 panel is an unscaled 3840x2160 display, so a non-DPI-
-- aware XWayland app renders at native pixel density (crisp) instead of a
-- pre-scaled 2560x1440 canvas that Hyprland then has to upsample 1.5x
-- (blurry). Previously set to `false` on the theory that DPI-aware XWayland
-- apps would size correctly against the real 1.5x scale, but the trade-off
-- bit for real: Spotify (Linux client has no native Wayland support, always
-- XWayland) confirmed via `xrandr` to be getting the pre-scaled 2560x1440
-- canvas and rendering visibly blurry. Reverted — Spotify's UI is now
-- physically small at native density instead; use its own Ctrl+= zoom (or
-- Settings) to compensate, rather than re-blurring it to get correct size.
hl.config({ xwayland = { force_zero_scaling = true } })

-- Omarchy gives each monitor its own block of ten workspaces (Samsung 1-10,
-- AOC 11-20, see default/hypr/monitor-workspaces.lua). The old pins of 1-3 to
-- DP-1 left stray workspaces 1-3 on the AOC that also showed up in the
-- Samsung's block, so they were dropped (2026-11-09). 4-6 sit in the
-- Samsung's own block, so pinning them there just keeps them persistent.
hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1", persistent = true })
