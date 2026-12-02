#!/usr/bin/sh
# @author nate zhou
# @since 2023,2026

# start a session D-Bus if the login session did not provide one
if [ -z "$DBUS_SESSION_BUS_ADDRESS" ]; then
    eval "$(dbus-launch --sh-syntax --exit-with-x11)"
    export DBUS_SESSION_BUS_ADDRESS DBUS_SESSION_BUS_PID
fi

autostart() {
    xrandr -s 2160x1440

    # PipeWire: its conf.d starts WirePlumber and pipewire-pulse
    pgrep -x pipewire >/dev/null || pipewire &

    # xwallpaper --zoom ${HOME}/.local/share/wallpaper &

    picom &

    # ${HOME}/.local/bin/lucia -d &

    xss-lock -- slock  &

    redshift -P -O 5000 &

    clipmenud &

    pgrep 'dunst' || dunst -conf ${HOME}/.config/dunst/dunstrc-offset &

    pgrep 'xob' || ${HOME}/.local/bin/xobd &

    # fcitx5 -d --verbose '*=0' &

}

config_x() {
    echo "Xft.dpi: 96" | xrdb -m

    xset r rate 200 30 &

    # key remaps are handled by kanata; XKB must not apply options
    setxkbmap -layout us &

    unclutter --timeout 3 &

    xbanish &

    touchpads=$(xinput list | grep -i "touchpad" | grep -oP 'id=\K[0-9]+')
    for touchpad in $touchpads ; do
        xinput set-prop "$touchpad" "libinput Tapping Enabled" 1
    done

    xset s on
    xset s 960

    export GTK_IM_MODULE=fcitx
    export XMODIFIERS=@im=fcitx
    export QT_IM_MODULE=fcitx
    export XDG_SESSION_TYPE=xorg

}

config_x; autostart;

damblocks --xsetroot &
exec  dwm
