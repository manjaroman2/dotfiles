-- exec-once = fcitx5 -d &
-- exec-once = mako &
-- exec-once = bash -c "mkfifo /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob && tail -f /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob | wob & disown" &
-- exec-once = systemctl --user import-environment &
-- exec-once = hash dbus-update-activation-environment 2>/dev/null &
-- exec-once = dbus-update-activation-environment --systemd &
-- exec-once = swayidle -w timeout 300 'swaylock -f -c 000000' before-sleep 'swaylock -f -c 000000'
hl.on("hyprland.start", function () 
  hl.exec_cmd("solaar -w hide")
  hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
  hl.exec_cmd("nm-applet --indicator")
  hl.exec_cmd("waybar")
  hl.exec_cmd("swaybg -o '*' -i ~/.config/hypr/Yerevan_Botanical_Garden_Greenhouse.jpg -m fill")
end)
