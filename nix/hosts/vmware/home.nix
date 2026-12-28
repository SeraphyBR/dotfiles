# Home Manager configuration for the VMware guest.
{ ... }:

{
  imports = [ ../../modules/home/common.nix ];

  home.stateVersion = "26.11";
}
