# Host-specific services and hardware utilities for the Y530.
{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  security.apparmor.enable = true;
  security.sudo.enable = false;

  programs.command-not-found.enable = true;
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };

  environment.systemPackages = with pkgs; [
    gparted
    iw
    jmtpfs
    lm_sensors
    pciutils
  ];
}
