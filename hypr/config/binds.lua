---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "ALT"

local primary_browser = "firefox"
local terminal = "kitty"
local file_manager = terminal .. " -e yazi" -- Fixed: Runs yazi in Kitty


-- Core Applications
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd(primary_browser))
hl.bind(mainMod .. " + Space",  hl.dsp.exec_cmd("/home/talon/.config/rofi/type-2/launcher.sh"))
hl.bind(mainMod .. " + E",          hl.dsp.exec_cmd(file_manager))
hl.bind(mainMod .. " + SHIFT + E",  hl.dsp.exec_cmd("dolphin")) -- Fixed: h1 -> hl typo
hl.bind(mainMod .. " + SHIFT + R",  hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + M",          hl.dsp.exec_cmd("/home/talon/.config/waybar/scripts/launch.sh"))

-- Dictation at cursor (xhisper)
-- Dictation at cursor (xhisper) — push-to-talk on Super+D.
-- XHISPER_QUIET=1 suppresses "(recording...)" typing while held (its
-- keystrokes could fire Super+letter binds otherwise). Release bind delays
-- 0.3s so Super is physically up before any status text is typed.
hl.bind("SUPER + D", hl.dsp.exec_cmd("env XHISPER_QUIET=1 xhisper"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("sh -c 'sleep 0.3; env XHISPER_QUIET=1 xhisper'"), { release = true })

-- fcc-claude terminal: chord Alt+LeftShift, Alt+RightShift, Enter.
-- Hyprland can't express multi-key chords, so LShift "arms" a 3s flag
-- (while Alt is held) and Enter "fires" only if the flag is fresh.
-- Both Return binds are needed: the SHIFT one shadows the plain one
-- when shifts are still held at Enter.
hl.bind(mainMod .. " + Shift_L",       hl.dsp.exec_cmd("~/.config/hypr/scripts/fcc-chord.sh arm"))
hl.bind(mainMod .. " + Return",        hl.dsp.exec_cmd("~/.config/hypr/scripts/fcc-chord.sh fire"))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd("~/.config/hypr/scripts/fcc-chord.sh fire"))

-- Select area with mouse and copy screenshot directly to clipboard
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))

-- Window Controls  
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("hyprctl dispatch exit"))

-- Focus Navigation (Vim Keys & Arrows)
hl.bind(mainMod .. " + H",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L",     hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",     hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",     hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Move Active Window (Vim Keys + Shift)
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))

-- Workspaces 1-5
for i = 1, 5 do
  hl.bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Resizing with Alt + Shift + Arrows (Resolved H/J/K/L conflict)
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 30, y = 0, relative = true }),  { repeating = true })
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.resize({ x = 0, y = 30, relative = true }),  { repeating = true })

-- Mouse Binds
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume & Brightness Controls
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),       { repeating = true, locked = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),      { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-source-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })

hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true, locked = true })