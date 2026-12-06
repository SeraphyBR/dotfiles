{ config, pkgs, ... }:

{
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.openssh.enable = true;
  services.blueman.enable = true;
  services.gnome.gnome-keyring.enable = true;

  services.thermald.enable = true;

}
