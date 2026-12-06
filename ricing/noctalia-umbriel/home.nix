# Home Manager configuration for the Noctalia + Umbriel Wayland profile.
{ config, lib, osConfig, pkgs, ... }:

{
  imports = [ ./programs.nix ];

  config = lib.mkIf osConfig.programs.umbriel.enable {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings = {
        shell = {
          font = "Fira Sans";
          settings_show_advanced = true;
        };
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Nord";
        };
      };
    };

    programs.zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
    };
    programs.starship.enable = true;

    gtk = {
      enable = true;
      font = {
        package = pkgs.fira-sans;
        name = "Fira Sans 11";
      };
      theme = {
        package = pkgs.adw-gtk3;
        name = "adw-gtk3-dark";
      };
      iconTheme = {
        package = pkgs.papirus-icon-theme;
        name = "Papirus-Dark";
      };
      gtk4.theme = config.gtk.theme;
    };

    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
      gtk.enable = true;
    };

    qt = {
      enable = true;
      platformTheme.name = "gtk3";
    };

    xdg.configFile."umbriel/config.toml".source = ./home/.config/umbriel/config.toml;
    xdg.configFile."kitty/kitty.conf".source = ./home/.config/kitty/kitty.conf;
    xdg.configFile."yazi".source = ./home/.config/yazi;
    xdg.configFile."zed/themes".source = ../../home/.config/zed/themes;
    xdg.dataFile."wallpapers".source = ../../home/wallpapers;

    # Seed a writable Zed settings.json (defaulting to OceanBox) so changes made in
    # Zed's GUI persist without read-only Nix store symlink errors.
    home.activation.seedZedSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p "$HOME/.config/zed"
      if [ -L "$HOME/.config/zed/settings.json" ] || [ ! -e "$HOME/.config/zed/settings.json" ]; then
        rm -f "$HOME/.config/zed/settings.json"
        install -m 644 ${./home/.config/zed/settings.json} "$HOME/.config/zed/settings.json"
      fi
    '';
  };
}
