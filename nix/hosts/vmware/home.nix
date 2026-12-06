# Home Manager base for the existing VMware installation.
{ pkgs, ... }:

{
  imports = [ ../../modules/home/common-dotfiles.nix ];

  home.username = "seraphybr";
  home.homeDirectory = "/home/seraphybr";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    git
    ripgrep
    fd
    bat
    eza
    htop
    jq
    wget
    curl
  ];

  home.shellAliases = {
    ll = "eza -lah";
    ls = "eza";
    rebuild = "sudo nixos-rebuild switch --flake ~/Git/dotfiles#vmware";
    update = "sudo nix flake update --flake ~/Git/dotfiles";
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
}
