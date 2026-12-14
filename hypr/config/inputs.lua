-- Input configuration

hl.config({
    input = {
        sensitivity = 1,
        scroll_factor = 0.3,
        accel_profile = "flat",
    },
     cursor = {
         no_hardware_cursors = 1,
     },
})

hl.config({
    input = {
        touchpad = {
            tap_to_click = true,
            clickfinger_behavior = true,
            natural_scroll = false,
            scroll_factor = 0.3, -- Optional
        },
    },
})
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down",       action = "close" })
hl.gesture({ fingers = 3, direction = "up",         action = "fullscreen" })
