-- Halo: a ring of peach, coral, lilac and ice light that slowly circles the
-- focused window, a soft glow that turns with it, and windows that float
-- into place like glass. Appearance > Animations still turns all of it off.

local ring = { "rgba(ffb08fff)", "rgba(ff7f86ff)", "rgba(b59cffff)", "rgba(8fd3ffff)", "rgba(ffb08fff)" }
local active_border_color = { colors = ring, angle = 45 }
local inactive_border_color = { colors = { "rgba(23263acc)", "rgba(141623cc)" }, angle = 45 }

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
    -- A halo of the same light around the focused window, turning with its border.
    shadow = {
      enabled = true,
      range = 24,
      render_power = 3,
      color = {
        colors = { "rgba(ffb08f38)", "rgba(ff7f8638)", "rgba(b59cff40)", "rgba(8fd3ff40)", "rgba(ffb08f38)" },
        angle = 45,
      },
      color_inactive = "rgba(06070c99)",
    },

    -- A thin inner sheen, like the edge of a pane of glass.
    glow = {
      enabled = true,
      range = 4,
      render_power = 4,
      color = {
        colors = { "rgba(ffb08f1c)", "rgba(8fd3ff20)", "rgba(ffb08f1c)" },
        angle = 45,
      },
      color_inactive = "rgba(00000000)",
    },
  },
})

-- Glass: windows float up and settle with the faintest give.
hl.curve("haloFloat", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1.02 } } })
hl.curve("haloSettle", { type = "bezier", points = { { 0.22, 1 }, { 0.36, 1 } } })
hl.curve("haloFade", { type = "bezier", points = { { 0.4, 0 }, { 0.7, 0.4 } } })
hl.curve("haloTurn", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "haloFloat", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "haloFade", style = "popin 94%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.6, bezier = "haloSettle" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3.2, bezier = "haloSettle" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "haloFloat", style = "popin 94%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "haloSettle", style = "slidefade 12%" })

-- The light circles once every ten seconds.
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "haloSettle" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "haloTurn", style = "loop" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 100, bezier = "haloTurn", style = "loop" })
hl.animation({ leaf = "glowangle", enabled = true, speed = 100, bezier = "haloTurn", style = "loop" })
