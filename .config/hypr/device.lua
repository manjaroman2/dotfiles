-- See https://wiki.hypr.land/configuring/core/devices/ 
-- input {
--     follow_mouse = 2 # 0|1|2|3
--     float_switch_override_focus = 2
--     kb_options = compose:ralt
--     # sensitivity = -0.91 @ 12000 DPI
--     sensitivity = 0.35
--     accel_profile = flat
-- }

hl.device({
    name          = "ydotoold-virtual-device",
    accel_profile = flat,
    sensitivity   = 0,
})
hl.device({
    name          = "logitech-g305-1",
    accel_profile = flat,
    sensitivity   = 0.35,
})
