rm -f "$HOME/.config/system_theme/rofi/theme.rasi"

cat <<EOF >"$HOME/.config/system_theme/rofi/theme.rasi"
* {
    bg: $bg;
    bg-alpha: $bg_alpha;
    fg: $fg;
    main: $main;
    light: $light;
    accent: $accent;
    rad: ${radius}px;
    b-size: ${border}px;
}
EOF
