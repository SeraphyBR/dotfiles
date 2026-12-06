# User packages for the Noctalia + Umbriel Wayland profile.
{ lib, osConfig, pkgs, ... }:

{
  config = lib.mkIf osConfig.programs.umbriel.enable {
    home.packages = with pkgs; [
      # Browser & editor (Zed config seeded writable from home/.config/zed/)
      google-chrome
      zed-editor

      # Optional integrations used by Noctalia v5 (clipboard history, night light, brightness)
      brightnessctl
      cliphist
      wl-clipboard
      wlsunset

      # Wayland screenshots
      grim
      satty
      slurp

      # Files, media & system monitor
      btop
      imv
      mpv
      yazi
      zathura
    ];
  };
}
