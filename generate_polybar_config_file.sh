rm ~/.config/system_theme/polybar/theme.ini

cat <<EOF >"$HOME/.config/system_theme/polybar/theme.ini"
[colors]
bg = $bg
bg_alpha = $bg_alpha
fg = $fg
main = $main
light = $light
accent = $accent
indicator = $indicator
inactive_bg = $inactive_bg
inactive_fg = $inactive_fg
unfocused_bg = $unfocused_bg
unfocused_fg = $unfocused_fg
urgent = $urgent

[theme]
radius = $radius
border = $border
EOF
