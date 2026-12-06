# Home Manager configuration for the Awesome Legacy profile.
{ config, lib, osConfig, pkgs, ... }:

{
  imports = [ ./programs.nix ];

  # Scope dotfiles and desktop theming to hosts/specialisations running AwesomeWM.
  config = lib.mkIf (osConfig.services.xserver.windowManager.awesome.enable) {
    home.file = {
      ".zshrc".source = ./home/.zshrc;
      ".zshenv".source = ./home/.zshenv;
      ".zlogin".source = ./home/.zlogin;
      ".p10k.zsh".source = ./home/.p10k.zsh;
      ".ideavimrc".source = ./home/.ideavimrc;
      ".xinitrc" = {
        source = ./home/.xinitrc;
        executable = true;
      };
    };

    services.picom = {
      enable = true;
      opacityRules = [ "92:class_g = 'Code'" ];
      backend = "glx";
      vSync = false;
      shadowExclude = [ "class_g = 'slop'" ];
    };

    gtk = {
      enable = true;
      font = { package = pkgs.cantarell-fonts; name = "Cantarell 11"; };
      theme = { package = pkgs.vimix-gtk-themes; name = "vimix-dark-compact-beryl"; };
      iconTheme = { package = pkgs.papirus-icon-theme; name = "Papirus-Dark"; };
      gtk3.extraConfig.gtk-decoration-layout = "appmenu:";
      gtk4.theme = config.gtk.theme;
    };

    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
      x11.enable = true;
    };

    qt = { enable = true; platformTheme.name = "gtk3"; };

    # Let NixOS manage XKB layouts.
    home.keyboard = null;

    xsession = {
      enable = true;
      scriptPath = ".xsession-hm";
      windowManager.command = "awesome";
    };

    xdg.configFile."awesome".source = ./home/.config/awesome;
    xdg.configFile."cava/config".source = ./home/.config/cava/config;
    xdg.configFile."kitty/kitty.conf".source = ./home/.config/kitty/kitty.conf;
    xdg.configFile."mpd/mpd.conf".source = ./home/.config/mpd/mpd.conf;
    xdg.configFile."ncmpcpp" = { source = ./home/.config/ncmpcpp; recursive = true; };
    xdg.configFile."nvim" = { source = ./home/.config/nvim; recursive = true; };
    xdg.configFile."ranger" = { source = ./home/.config/ranger; recursive = true; };
    xdg.configFile."rofi".source = ./home/.config/rofi;
    xdg.configFile."qutebrowser".source = ./home/.config/qutebrowser;
    xdg.configFile."zathura".source = ./home/.config/zathura;
    xdg.dataFile."awesome-legacy/scripts".source = ./scripts;
    xdg.dataFile."wallpapers".source = ../../home/wallpapers;

    xresources.properties = {
      "Sxiv.font" = "Fira Code:size=12";
      "Sxiv.foreground" = "#222222";
      "Sxiv.background" = "#A0C28A";
    };
  };
}
