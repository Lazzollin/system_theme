rm ~/.config/system_theme/i3/i3conf

cat <<EOF >"$HOME/.config/system_theme/i3/i3conf"
set \$bg $bg
set \$bg_alpha $bg_alpha
set \$fg $fg
set \$main $main
set \$light $light
set \$accent $accent
set \$radius $radius
set \$border $border
set \$gaps_inner $gaps_inner
set \$gaps_outer $gaps_outer
set \$indicator $indicator
set \$inactive_bg $inactive_bg
set \$inactive_fg $inactive_fg
set \$unfocused_bg $unfocused_bg
set \$unfocused_fg $unfocused_fg
set \$urgent $urgent
EOF

cat "$HOME/.config/system_theme/i3/i3conf_base" >>"$HOME/.config/system_theme/i3/i3conf"
