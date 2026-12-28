# Shared Home Manager configuration imported by all hosts (Linux and macOS).
{ config, lib, pkgs, ... }:

{
  imports = [ ./scripts ];
  home.username = "seraphybr";
  home.homeDirectory = lib.mkDefault (
    if pkgs.stdenv.hostPlatform.isDarwin then "/Users/seraphybr" else "/home/seraphybr"
  );

  programs.home-manager.enable = true;

  xdg.enable = true;
  xdg.userDirs = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    createDirectories = true;
    setSessionVariables = false;
    desktop = "${config.home.homeDirectory}/Área de trabalho";
    documents = "${config.home.homeDirectory}/Documentos";
    download = "${config.home.homeDirectory}/Downloads";
    music = "${config.home.homeDirectory}/Músicas";
    pictures = "${config.home.homeDirectory}/Imagens";
    publicShare = "${config.home.homeDirectory}/Público";
    templates = "${config.home.homeDirectory}/Modelos";
    videos = "${config.home.homeDirectory}/Vídeos";
  };

  home.sessionVariables = {
    TERMINAL = "kitty";
    EDITOR = "nvim";
  };

  home.packages =
    with pkgs;
    [
      bat
      curl
      eza
      fd
      gh
      git
      htop
      jq
      ripgrep
      wget
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      # On macOS, Kitty is installed as a native Homebrew Cask (.app).
      kitty
    ];

  home.shellAliases = {
    ll = "eza -lah";
    ls = "eza";
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "SeraphyBR";
        email = "luisjuniorbr@gmail.com";
      };
      credential = {
        "https://github.com".helper = [
          ""
          "!${pkgs.gh}/bin/gh auth git-credential"
        ];
        "https://gist.github.com".helper = [
          ""
          "!${pkgs.gh}/bin/gh auth git-credential"
        ];
      };
    };
  };
}
