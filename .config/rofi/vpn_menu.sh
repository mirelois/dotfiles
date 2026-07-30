#!/bin/bash


opt1="<span font='30px'>󰖂</span> HASLab"
opt2="<span font='30px'>󰖂</span> INESC"
opt3="<span font='30px'></span> Disable"

if [ -z $(pgrep openvpn) ];
then
    STATE="Off"
    opt=$(printf "$opt1\n$opt2" | rofi -dmenu -format i -markup-rows -p "VPN ($STATE): ")
    case "$opt" in
        "0") pkexec vpn-haslab;;
        "1") pkexec vpn-inesc;;
    esac
else
    STATE="On"
    opt=$(printf "$opt3" | rofi -dmenu -format i -markup-rows -p "VPN ($STATE): ")
    case "$opt" in
        "0") pkexec killall openvpn;;
    esac
fi


