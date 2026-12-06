# Packages and desktop apps for the Awesome Legacy profile, enabled only when AwesomeWM is active.
{ lib, osConfig, pkgs, ... }:

{
  config = lib.mkIf (osConfig.services.xserver.windowManager.awesome.enable) {
    programs.vscode = {
      enable = true;
      package = pkgs.vscode-fhs;
    };

    home.packages = with pkgs; [
      arandr
      betterlockscreen
      brightnessctl
      caffeine-ng
      calc
      cava
      cmatrix
      dragon-drop
      fbcat
      ffmpeg
      ffmpegthumbnailer
      gcolor3
      gucharmap
      hsetroot
      libnotify
      mesa-demos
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
      simple-scan
      slop
      snixembed
      sxiv
      telegram-desktop
      thunderbird
      transmission_4-gtk
      udiskie
      virt-manager
      wmctrl
      xautolock
      xclip
      xdpyinfo
      xev
      xkill
      xrandr
      zathura
    ] ++ lib.optionals pkgs.stdenv.hostPlatform.isx86_64 [
      discord
      insomnia
    ];
  };
}
