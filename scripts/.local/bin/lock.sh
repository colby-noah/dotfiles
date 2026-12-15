#!/usr/bin/env bash
# ~/.local/bin/lock.sh — Tokyo Night lock screen using i3lock-color
# Colors are RRGGBBAA (last two digits = opacity; 00 = invisible, ff = solid).

bg=1a1b26cc        # dark navy, slightly see-through over the blur
fg=c0caf5ff        # main text
dim=565f89ff       # secondary text
blue=7aa2f7ff
cyan=7dcfffff
magenta=bb9af7ff
red=f7768eff
clear=00000000

font="BlexMono Nerd Font"

exec i3lock \
  --nofork \
  --blur 8 \
  --color=1a1b26ff \
  --clock --indicator \
  --radius 110 --ring-width 6 \
  \
  --inside-color=$bg       --ring-color=$blue \
  --insidever-color=$bg    --ringver-color=$cyan \
  --insidewrong-color=$bg  --ringwrong-color=$red \
  --line-color=$clear      --separator-color=$clear \
  --keyhl-color=$magenta   --bshl-color=$red \
  \
  --time-str="%H:%M"       --time-color=$fg  --time-font="$font" --time-size=40 \
  --date-str="%a %b %d"    --date-color=$dim --date-font="$font" --date-size=16 \
  --verif-text="checking…" --verif-color=$cyan --verif-font="$font" \
  --wrong-text="nope"      --wrong-color=$red  --wrong-font="$font" \
  --noinput-text="empty"   --layout-color=$dim \
  --pass-media-keys --pass-volume-keys --pass-screen-keys
