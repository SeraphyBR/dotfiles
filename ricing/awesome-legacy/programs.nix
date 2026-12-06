# Packages for the Awesome Legacy profile, enabled only when AwesomeWM is active.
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
      libnotify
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
