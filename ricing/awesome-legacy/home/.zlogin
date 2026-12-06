# Auto startx for tty1
if [ -z "$DISPLAY" ] && [ "$TTY" = "/dev/tty1" ]
then
    exec startx -- -keeptty -logfile "$HOME/.xorg.log"
fi
