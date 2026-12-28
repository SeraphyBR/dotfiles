# Shared nix-darwin base imported by all macOS hosts.
{ lib, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  programs.nh = {
    enable = true;
    flake = lib.mkDefault "/Users/seraphybr/Git/dotfiles";
  };
  # Require confirmation after showing the package diff before activating (`nh --ask`).
  environment.variables.NH_ASK = "1";

  # Official macOS Sonoma+ PAM drop-in (/etc/pam.d/sudo_local) for Touch ID sudo.
  security.pam.services.sudo_local.touchIdAuth = true;

  # Enable system-wide Zsh integration (/etc/zshrc, completion paths, Nix PATH).
  programs.zsh.enable = true;

  # Ensure Homebrew binaries are available in non-login shells too.
  environment.systemPath = [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];
}
