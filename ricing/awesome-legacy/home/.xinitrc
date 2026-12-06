#!/bin/sh

if test -z "$DBUS_SESSION_BUS_ADDRESS"; then
    eval $(dbus-launch --exit-with-session --sh-syntax)
fi

if command -v dbus-update-activation-environment >/dev/null 2>&1; then
    dbus-update-activation-environment DISPLAY XAUTHORITY
fi

# Restarts gnome-keyring as user
# Fix for using with home-manager
gnome-keyring-daemon -r
export SSH_AUTH_SOCK

# If using nvidia as main graphics card
xrandr --setprovideroutputsource 1 0 2>/dev/null || true
xrandr --auto

# Delegates to Home Manager's xsession wrapper (.xprofile, hm-graphical-session.target / picom, and awesome).
exec sh "$HOME/.xsession-hm"
