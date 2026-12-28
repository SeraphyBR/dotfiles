# Shared NixOS base imported by all hosts.
{ lib, pkgs, ... }:

{
  imports = [ ./dev.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  programs.nh = {
    enable = true;
    flake = lib.mkDefault "/home/seraphybr/Git/dotfiles";
  };
  # Require confirmation after showing the package diff before activating (`nh --ask`).
  environment.variables.NH_ASK = "1";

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
  programs.zsh = {
    enable = true;
    # Print the expanded command (dimmed, on stderr) whenever an interactive alias runs.
    interactiveShellInit = ''
      _print_alias_expansion() {
        local trimmed="''${1#"''${1%%[![:space:]]*}"}"
        local cmd="''${trimmed%%[[:space:]]*}"
        if (( $+aliases[$cmd] )); then
          print -rn -- $'\e[2m→ ' >&2
          print -r -- "$2"$'\e[0m' >&2
        fi
      }
      autoload -Uz add-zsh-hook
      add-zsh-hook preexec _print_alias_expansion
    '';
  };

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
