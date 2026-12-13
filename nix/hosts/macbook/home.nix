# Home Manager configuration for the Apple Silicon MacBook Air.
{ lib, pkgs, ... }:

{
  imports = [ ../../modules/home/common.nix ];

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    fastfetch
    ffmpeg
    neovim
    ranger
  ];

  home.shellAliases = {
    rebuild = "sudo darwin-rebuild switch --flake ~/Git/dotfiles#macbook";
    update = "nix flake update --flake ~/Git/dotfiles";
  };

  home.file = {
    ".aerospace.toml".source = ./home/.aerospace.toml;
    ".p10k.zsh".source = ./home/.p10k.zsh;
    ".zprofile".source = ./home/.zprofile;
    ".zshenv".source = ./home/.zshenv;
    ".zshrc".source = ./home/.zshrc;

    # Shared custom T3 Code themes (ForestBox & OceanBox).
    ".t3/userdata/themes/forestbox.json".source = ../../../home/.t3/themes/forestbox.json;
    ".t3/userdata/themes/oceanbox.json".source = ../../../home/.t3/themes/oceanbox.json;
  };

  xdg.configFile = {
    "kitty/kitty.conf".source = ./home/.config/kitty/kitty.conf;
    "kitty/macos-lauch-services-cmdline".source = ./home/.config/kitty/macos-lauch-services-cmdline;
    "kitty/themes".source = ../../../home/.config/kitty/themes;
    "zed/themes".source = ../../../home/.config/zed/themes;
  };

  # Seed writable Zed settings when absent (matches ricing/noctalia-umbriel/home.nix).
  home.activation.seedZedSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/.config/zed"
    if [ -L "$HOME/.config/zed/settings.json" ] || [ ! -e "$HOME/.config/zed/settings.json" ]; then
      rm -f "$HOME/.config/zed/settings.json"
      install -m 644 ${../../../home/.config/zed/settings.json} "$HOME/.config/zed/settings.json"
    fi
  '';

  # Seed writable LazyVim config when absent so Lazy.nvim can update lazy-lock.json
  # and worktree switches never leave dangling out-of-store symlinks.
  home.activation.seedNvimConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -L "$HOME/.config/nvim" ] || [ ! -e "$HOME/.config/nvim" ]; then
      rm -rf "$HOME/.config/nvim"
      mkdir -p "$HOME/.config/nvim"
      cp -R ${./home/.config/nvim}/. "$HOME/.config/nvim/"
      chmod -R u+w "$HOME/.config/nvim"
    fi
  '';
}
