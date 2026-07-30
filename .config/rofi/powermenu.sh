#!/bin/bash


opt1="<span font='Font Awesome 30'>\Uf033e  </span><span font='20px'>Lockscreen</span>"
opt2="<span font='Font Awesome 30'>\Uf0343  </span><span font='20px'>Logout</span>"
opt3="<span font='Font Awesome 30'>\Uf04b2  </span><span font='20px'>Suspend</span>"
opt4="<span font='Font Awesome 30'>\Uf0709  </span><span font='20px'>Reboot</span>"
opt5="<span font='Font Awesome 30'>\Uf0425  </span><span font='20px'>Poweroff</span>"  


opt=$(printf "$opt1\n$opt2\n$opt3\n$opt4\n$opt5\n" | rofi -dmenu -format i -markup-rows -p "Power Menu: ")

case "$opt" in
    "0") swaylock -i $(find ~/wallpapers/ -type f | shuf -n 1);;
    "1") sway exit;;
    "2") systemctl suspend;;
    "3") systemctl reboot;;
    "4") systemctl poweroff;;
esac

