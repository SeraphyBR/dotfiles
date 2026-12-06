# VMware guest host entrypoint (desktop ricing is composed in flake.nix).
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
  ];

  system.stateVersion = "26.11";
}
