#!/bin/bash
i3status | (read line && echo "$line" && read line && echo "$line" && read line && echo "$line" && while :
do
  read line
  if pactl get-source-mute @DEFAULT_SOURCE@ | grep -q yes; then
    mic='{"full_text":"MIC OFF","color":"#FFFF00","min_width":"MIC OFF","align":"left"},'
  else
    mic='{"full_text":"MIC ON","color":"#50FA7B","min_width":"MIC OFF","align":"left"},'
  fi
  echo "${line/'{"name":"volume"'/$mic'{"name":"volume"'}" || exit 1
done)
