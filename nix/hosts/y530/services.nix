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

  # Development service retained from the Y530 host setup.
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_13;
    authentication = pkgs.lib.mkOverride 13 ''
      local all all trust
      host all all all trust
    '';
  };

  services.thermald.enable = true;

}
