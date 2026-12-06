# Home Manager configuration for the Y530 host.
{ ... }:

{
  imports = [
    ../../modules/home/common.nix
    ../../../ricing/awesome-legacy/home.nix
  ];

  home.stateVersion = "23.11";
}
