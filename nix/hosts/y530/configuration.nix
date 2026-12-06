# Lenovo Legion Y530 host configuration.
{ ... }:

{
  imports = [
    ../../modules/nixos/common.nix
    ./users.nix
    ./hardware.nix
    ./network.nix
    ./boot.nix
    ./packages.nix
    ./services.nix
    ./specialisations.nix
    ../../../ricing/awesome-legacy/system.nix
  ];

  home-manager.users.root = {
    home.stateVersion = "23.11";
    xdg.enable = true;
    manual.manpages.enable = false;
    manual.html.enable = false;
    manual.json.enable = false;
  };

  # Preserved from the initial NixOS installation on this laptop.
  system.stateVersion = "20.03";
}
