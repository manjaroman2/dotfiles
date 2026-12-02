-- input {
--     follow_mouse = 2 # 0|1|2|3
--     float_switch_override_focus = 2
--     kb_options = compose:ralt
--     # sensitivity = -0.91 @ 12000 DPI
--     sensitivity = 0.35
--     accel_profile = flat
-- }
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "compose:ralt",
        kb_rules   = "",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- See https://wiki.hypr.land/configuring/core/devices/ 
hl.device({
    name          = "ydotoold-virtual-device",
    accel_profile = flat,
    sensitivity   = 0,
})
hl.device({
    name          = "logitech-g305-1",
    accel_profile = flat,
    sensitivity   = -0.45,
})
