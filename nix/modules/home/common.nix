# Shared Home Manager configuration imported by all hosts.
{ pkgs, ... }:

{
  home.username = "seraphybr";
  home.homeDirectory = "/home/seraphybr";

  programs.home-manager.enable = true;

  xdg.enable = true;
  xdg.userDirs = {
    enable = true;
    setSessionVariables = false;
  };

  home.sessionVariables = {
    TERMINAL = "kitty";
    EDITOR = "nvim";
  };

  home.packages = with pkgs; [
    bat
    curl
    eza
    fd
    gh
    git
    htop
    jq
    kitty
    ripgrep
    wget
  ];

  home.shellAliases = {
    ll = "eza -lah";
    ls = "eza";
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "SeraphyBR";
      email = "luisjuniorbr@gmail.com";
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    withPython3 = false;
    withRuby = false;
  };
}
