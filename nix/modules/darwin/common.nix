# Shared nix-darwin base imported by all macOS hosts.
{ ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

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
