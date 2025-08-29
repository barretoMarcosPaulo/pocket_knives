#!/bin/bash

LOCK_FILE="$HOME/.workspace_lock_state"

if [ -f "$LOCK_FILE" ]; then
    while IFS="=" read -r key val; do
        schema="${key%%.*}"
        option="${key#*.}"
        if [[ "$schema" == "dash-to-dock" ]]; then
            gsettings set org.gnome.shell.extensions.dash-to-dock "$option" "$val"
        else
            gsettings set org.gnome.desktop.wm.keybindings "$key" "$val"
        fi
    done < "$LOCK_FILE"
    rm "$LOCK_FILE"
    notify-send "Workspaces destravados"
else

    {
        echo "switch-to-workspace-left=$(gsettings get org.gnome.desktop.wm.keybindings switch-to-workspace-left)"
        echo "switch-to-workspace-right=$(gsettings get org.gnome.desktop.wm.keybindings switch-to-workspace-right)"
        echo "switch-to-workspace-up=$(gsettings get org.gnome.desktop.wm.keybindings switch-to-workspace-up)"
        echo "switch-to-workspace-down=$(gsettings get org.gnome.desktop.wm.keybindings switch-to-workspace-down)"
        echo "switch-to-workspace-last=$(gsettings get org.gnome.desktop.wm.keybindings switch-to-workspace-last)"
        echo "switch-to-workspace-1=$(gsettings get org.gnome.desktop.wm.keybindings switch-to-workspace-1)"
        echo "switch-to-workspace-2=$(gsettings get org.gnome.desktop.wm.keybindings switch-to-workspace-2)"
        echo "dash-to-dock.scroll-action=$(gsettings get org.gnome.shell.extensions.dash-to-dock scroll-action)"
        echo "dash-to-dock.scroll-switch-workspace=$(gsettings get org.gnome.shell.extensions.dash-to-dock scroll-switch-workspace)"
    } > "$LOCK_FILE"

    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-left "[]"
    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-right "[]"
    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-up "[]"
    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-down "[]"
    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-last "[]"
    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-1 "[]"
    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-2 "[]"

    gsettings set org.gnome.shell.extensions.dash-to-dock scroll-action 'do-nothing'
    gsettings set org.gnome.shell.extensions.dash-to-dock scroll-switch-workspace false

    notify-send "Workspaces travados"
fi

