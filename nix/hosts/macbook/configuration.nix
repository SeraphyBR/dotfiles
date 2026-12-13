# nix-darwin host configuration for the Apple Silicon MacBook Air.
{ ... }:

{
  imports = [
    ../../modules/darwin/common.nix
    ./defaults.nix
    ./homebrew.nix
  ];

  networking.hostName = "MacBook-Air-de-SeraphyBR";
  system.primaryUser = "seraphybr";

  users.users.seraphybr = {
    name = "seraphybr";
    home = "/Users/seraphybr";
  };

  # Used for nix-darwin backwards compatibility (never change after initial install).
  system.stateVersion = 6;
}
