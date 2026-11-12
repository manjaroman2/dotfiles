-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output   = "DP-1",
    mode     = "highres@highrr",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output    = "DP-2",
    mode      = "highres@highrr",
    position  = "2560x-470",
    scale     = "1",
    transform = 3,
})

