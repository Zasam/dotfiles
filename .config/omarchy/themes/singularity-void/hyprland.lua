-- Singularity Void: steel-blue -> violet gradient border, small rounded corners.
-- The Omarchy shell mirrors decoration:rounding, so launcher/menu popups round too.
local active_border_color = { colors = { "rgba(5B8DB8ee)", "rgba(A78BFAee)" }, angle = 45 }
local inactive_border_color = "rgb(1E2A3D)"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },
  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
  decoration = {
    rounding = 6,
    rounding_power = 3,
  },
})
