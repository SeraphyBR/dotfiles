{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    fira-code
    cantarell-fonts
    open-sans
    noto-fonts
    noto-fonts-cjk-sans
    corefonts
    nerd-fonts.fira-code
  ];

  home-manager.useUserPackages = true;
  home-manager.useGlobalPkgs = true;

  home-manager.users.seraphybr.imports = [
    ../../modules/home/common-dotfiles.nix
    ../../../ricing/awesome-legacy/home.nix
  ];

  home-manager.users.seraphybr = {
    home.stateVersion = "23.11";
    home.packages = with pkgs; [
      calc
      gh
      thunderbird
      telegram-desktop
      discord
      neovim
      simple-scan
      virt-manager
      geoclue2
      transmission_4-gtk
      insomnia
      gcolor2
      gucharmap
      libnotify
    ];

    programs = {
      home-manager.enable = true;
      vscode = {
        enable = true;
        package = pkgs.vscode-fhs;
      };
      git = {
        enable = true;
        settings.user = {
          name = "SeraphyBR";
          email = "luisjuniorbr@gmail.com";
        };
      };
    };

    xdg.enable = true;
    xdg.userDirs.enable = true;
    home.keyboard = null;

    # Keep these defaults available across desktop profiles.
    home.sessionVariables = {
      TERMINAL = "kitty";
      EDITOR = "nvim";
    };

    manual.manpages.enable = false;
    manual.html.enable = false;
    manual.json.enable = false;
  };

  home-manager.users.root = {
    home.stateVersion = "23.11";
    xdg.enable = true;
    manual.manpages.enable = false;
    manual.html.enable = false;
    manual.json.enable = false;
  };
}
