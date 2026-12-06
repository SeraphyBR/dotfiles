# Host-specific packages for the VMware guest.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    fuse3
  ];
}
