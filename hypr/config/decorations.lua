-- Look and feel configuration
-- Indigo & Grape Theme Palette
local INDIGO      = "rgba(8a92f6ff)"
local GRAPE       = "rgba(b582bdff)"
local DARK_GRAPE  = "rgba(333654ff)"



-- Look and feel configuration

hl.config({
    general = {
        gaps_in = 8,
        gaps_out = 20,
        border_size = 2,
        extend_border_grab_area = 10,
        resize_on_border = true,
        col = {
            active_border = {
                colors = { INDIGO, GRAPE },
                angle = 45,
            },
            inactive_border = DARK_GRAPE,
        },
    },
    group = {
        col = {
            border_active = INDIGO,
            border_inactive = DARK_GRAPE,
            border_locked_active = GRAPE,
            border_locked_inactive = DARK_GRAPE,
        },
        groupbar = {
            col = {
                active = INDIGO,
                inactive = DARK_GRAPE,
                locked_active = GRAPE,
                locked_inactive = DARK_GRAPE,
            },
        },
    },
    decoration = {
        dim_special = 0.3,
        rounding = 20,
        rounding_power = 9,
        active_opacity = 1,
        inactive_opacity = 0.85,
        fullscreen_opacity = 1,
        
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        
        blur = {
            size = 5,
            passes = 4,
            special = true,
        },
    },
})


-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/

-- Default beziers
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("overshoot",      { type = "bezier", points = { {0.5, 0.9}, {0.1, 1.1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 500, dampening = 35 })
hl.curve("rubber",         { type = "spring", mass = 1, stiffness = 200,  dampening = 15 })

-- Animations
hl.animation({ leaf = "global",              enabled = true, speed = 3, bezier = "quick"                 })
hl.animation({ leaf = "windows",             enabled = true, speed = 3, spring = "easy",  style = "slide" })
hl.animation({ leaf = "workspaces",          enabled = true, speed = 5, bezier = "quick", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 2, bezier = "quick", style = "slide top"})
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "quick", style = "slide bottom"})
