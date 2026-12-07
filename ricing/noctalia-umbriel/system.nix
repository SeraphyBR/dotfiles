# Noctalia v5 desktop shell + Umbriel Wayland compositor + Noctalia Greeter + Luciole.
{ inputs, lib, pkgs, ... }:

{
  imports = [
    inputs.luciole.nixosModules.default
    ../../nix/modules/nixos/ai-tools.nix
  ];

  home-manager.users.seraphybr.imports = [ ./home.nix ];

  programs.umbriel = {
    enable = true;
    # Skip colorimetry-test 1e-4 floating-point epsilon flake on aarch64-linux.
    package = lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 (
      pkgs.umbriel.overrideAttrs { doCheck = false; }
    );
  };
  programs.luciole.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "seraphybr" ];
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
  };

  # Native Wayland backend for Google Chrome and Chromium/Electron apps.
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Required by Noctalia GSettings color-scheme/icon-theme integration, libsecret,
  # Google Chrome credential storage, and Luciole/GVfs trash & remote mounts.
  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.seraphybr.enableGnomeKeyring = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Fallback fonts for emojis, Nerd Font symbols (Yazi/Noctalia/Starship), and web UIs
  # while keeping Fira Sans + Fira Code (from nix/modules/nixos/common.nix) as primary fonts.
  fonts.packages = with pkgs; [
    inter
    nerd-fonts.symbols-only
    noto-fonts-color-emoji
  ];
}
