# Local user account for the VMware guest.
{ pkgs, ... }:

{
  users.users.seraphybr = {
    isNormalUser = true;
    description = "SeraphyBR";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };
}
