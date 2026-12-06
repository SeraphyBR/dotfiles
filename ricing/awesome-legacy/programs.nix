# Programs used by the old X11/Awesome setup. The same condition also keeps
# these apps out of the Y530's alternate desktop entries.
{ lib, osConfig, pkgs, ... }:

{
  config = lib.mkIf (osConfig.services.xserver.windowManager.awesome.enable) {
    home.packages = with pkgs; [
      arandr
      betterlockscreen
      brightnessctl
      cava
      ffmpeg
      ffmpegthumbnailer
      glxinfo
      hacksaw
      hsetroot
      mpd
      mpc
      mpv
      ncmpcpp
      pavucontrol
      playerctl
      qutebrowser
      ranger
      rofi
      scrot
      shotgun
      sxiv
      udiskie
      ueberzug
      wmctrl
      xautolock
      xclip
      xdragon
      xorg.xdpyinfo
      xorg.xev
      xorg.xkill
      xorg.xrandr
      youtube-dl
      zathura
    ];
  };
}
