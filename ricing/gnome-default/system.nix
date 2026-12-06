# GNOME Shell desktop environment and GDM display manager.
{ ... }:

{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  imports = [ ./programs.nix ];
}
