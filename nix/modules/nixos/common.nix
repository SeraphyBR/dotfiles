# Shared NixOS base imported by all hosts.
{ pkgs, ... }:

{
  imports = [ ./dev.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";
  console.useXkbConfig = true;

  networking.networkmanager.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.openssh.enable = true;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
  programs.zsh.enable = true;

  fonts.packages = with pkgs; [
    cantarell-fonts
    corefonts
    fira-code
    fira-sans
    nerd-fonts.fira-code
    noto-fonts
    noto-fonts-cjk-sans
    open-sans
  ];

  environment.systemPackages = with pkgs; [
    eza
    fastfetch
    git
    htop
    kitty.terminfo
    psmisc
    unrar
    unzip
    wget
  ];
}
