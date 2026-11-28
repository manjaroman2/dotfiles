local mainMod = "SUPER"

local def = require("defaults")

-- local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)

-- bind = $mainMod, G, exec, notify-send -t 1500 "🎮 Gaming Mode" "Keybinds disabled" && hyprctl dispatch submap clean
-- submap = clean
-- bindd = $mainMod, 1, Switch to workspace 1, workspace, 1
-- bindd = $mainMod, 2, Switch to workspace 2, workspace, 2
-- bindd = $mainMod, 3, Switch to workspace 3, workspace, 3
-- bindd = $mainMod, 4, Switch to workspace 4, workspace, 4
-- bindd = $mainMod, 5, Switch to workspace 5, workspace, 5
-- bind = $mainMod, G, exec, notify-send -t 1500 "💻 Normal Mode" "Keybinds enabled" && hyprctl dispatch submap reset
-- bind = , F24, exec, ~/.config/hypr/monk_micro.sh
hl.bind("f24", hl.dsp.exec_cmd("~/.config/hypr/monk_micro.sh"))
-- submap = reset

hl.bind(mainMod .. " + return", hl.dsp.exec_cmd(def.terminal))
hl.bind(mainMod .. " + q", hl.dsp.exec_cmd(def.browser))
hl.bind(mainMod .. " + e", hl.dsp.exec_cmd(def.filemanager))
hl.bind(mainMod .. " + c", hl.dsp.window.close())
hl.bind(mainMod .. " + r", hl.dsp.exec_cmd(def.applauncher))
hl.bind(mainMod .. " + v", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + f", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + u", hl.dsp.layout("togglesplit"))    -- dwindle only
-- bindd = $mainMod, O, Show/Hide Waybar, exec, killall -SIGUSR1 waybar
-- bindd = $mainMod, P, Restart Waybar, exec, killall -SIGUSR2 waybar
-- bindd = , Print, Creates a screenshot of the active window, exec, grimblast save area ~/screenshots/$(date +%Y-%m-%d_%H-%M-%S).png

hl.bind(mainMod .. " + SHIFT + H",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + l",  hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + k",  hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + j",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

for i = 1, 10 do
    local key = i % 10
    -- Switch workspaces with mainMod + [0-9]
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    -- Move active window to a workspace with mainMod + SHIFT + [0-9]
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. key, function() 
      hl.dsp.focus({ workspace = i})
      hl.dsp.window.move({ workspace = i })
    end)
end


hl.bind(mainMod .. " + CTRL + h", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + l", hl.dsp.focus({ workspace = "e+1" }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- bind = , F8, sendshortcut, CTRL SHIFT, M, class:^(discord)$
hl.bind("F8", hl.dsp.send_shortcut({ mods = "CTRL + SHIFT", key = "M", window = "class:(discord)" }), { locked = true })
