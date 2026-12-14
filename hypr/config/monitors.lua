-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = "MONITOR1",
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })

-- Default for all monitors
hl.monitor({
    output    = MONITOR1,
    mode      = "preferred",
    position  = "auto",
    scale     = "1.2",
})

-- Laptop panel
hl.monitor({
    output    = "eDP-1",
    mode      = "preferred",
    position  = "0x0",
    scale     = "1.2",
})

-- 4K Dell P2715Q — larger text (27" 4K, ~109 ppi effective at 1.5)
hl.monitor({
    output    = "DP-3",
    mode      = "preferred",
    position  = "1920x0",
    scale     = "1.5",
})

-- Dell S2422HG
hl.monitor({
    output    = "DP-4",
    mode      = "preferred",
    position  = "4480x0",
    scale     = "1.2",
})
