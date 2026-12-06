# Home Manager configuration for the VMware guest.
{ ... }:

{
  imports = [ ../../modules/home/common.nix ];

  home.stateVersion = "26.11";

  home.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/Git/dotfiles#vmware";
    update = "sudo nix flake update --flake ~/Git/dotfiles";
  };
}
