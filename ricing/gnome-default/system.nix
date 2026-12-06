# The VMware's normal desktop stays GNOME; Awesome Legacy is an opt-in boot
# specialisation layered on top of this host configuration.
{ ... }:

{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  imports = [ ./programs.nix ];
}
