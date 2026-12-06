{ config, lib, pkgs, ... }:

{
  imports = [ ../../nix/overlays/awesome-pinned.nix ];

  services.libinput.enable = true;

  services.xserver = {
    enable = true;
    xkb = {
      layout = "br,us";
      variant = "abnt2,intl";
      options = "grp:shifts_toggle";
    };
    desktopManager.xterm.enable = false;
    displayManager.lightdm = {
      enable = true;
      background = ./assets/grub-splash.jpg;
      greeters.gtk = {
        enable = true;
        theme = {
          package = pkgs.vimix-gtk-themes;
          name = "vimix-dark-laptop-beryl";
        };
        cursorTheme = {
          package = pkgs.bibata-cursors;
          name = "Bibata_Oil";
          size = 24;
        };
        indicators = [ "~clock" "~spacer" "~session" "~language" "~a11y" "~power" ];
      };
    };
    displayManager.sessionCommands = ''
      ${pkgs.xrdb}/bin/xrdb -merge $HOME/.Xresources
    '';
    updateDbusEnvironment = true;
    serverFlagsSection = ''
      Option "BlankTime" "0"
      Option "StandbyTime" "0"
      Option "SuspendTime" "0"
      Option "OffTime" "0"
    '';
    windowManager.awesome = {
      enable = true;
      luaModules = with pkgs.luaPackages; [
        luarocks
        luadbi-mysql
        lgi
      ];
    };
  };

  services.displayManager.defaultSession = "none+awesome";

  fonts.packages = with pkgs; [ font-awesome_4 material-design-icons ];

  security.polkit.enable = true;
  security.pam.services.seraphybr.enableGnomeKeyring = true;
  services.gnome.gnome-keyring.enable = true;

  virtualisation.libvirtd.enable = true;
  users.users.seraphybr.extraGroups = [ "libvirtd" ];
  programs.steam.enable = lib.mkIf pkgs.stdenv.hostPlatform.isx86_64 true;

  environment.pathsToLink = [ "/libexec" ];
  environment.systemPackages = with pkgs; [
    polkit_gnome
    pulseaudio # pactl CLI for volume widgets and keybinds on PipeWire
  ];

  services.redshift = {
    enable = true;
    executable = "/bin/redshift-gtk";
    brightness = { day = "1"; night = "1"; };
    temperature = { day = 5500; night = 3700; };
  };

  location = {
    provider = "manual";
    latitude = -19.917299;
    longitude = -43.934559;
  };

  services.getty.helpLine = ''

            [0;34;40m ███    ██ ██ ██   ██  ██████  ███████ 
            [0;34;40m ████   ██ ██  ██ ██  ██    ██ ██      
            [0;34;40m ██ ██  ██ ██   ███   ██    ██ ███████ 
            [0;34;40m ██  ██ ██  ██ ██  ██    ██      ██ 
            [0;34;40m ██   ████ ██ ██   ██  ██████  ███████ 
            [0;37;40m

  '';

  systemd.services.betterlockscreen = {
    enable = true;
    description = "Locks screen when going to sleep/suspend";
    environment = { DISPLAY = ":0"; };
    serviceConfig = {
      User = "seraphybr";
      Type = "simple";
      ExecStart = ''${pkgs.betterlockscreen}/bin/betterlockscreen -l'';
      TimeoutSec = "infinity";
      alias = [ "betterlockscreen@seraphybr.service" ];
    };
    before = [ "sleep.target" "suspend.target" ];
    wantedBy = [ "sleep.target" "suspend.target" ];
  };

  # These colors are part of the legacy visual style. The splash image only
  # takes effect on hosts that actually use GRUB.
  boot.kernelParams = [
    "vt.default_red=0x4c,0xff,0xa3,0xdb,0x5c,0xb9,0x27,0xff,0x63,0xf9,0x4f,0xdb,0x69,0xb9,0x70,0xff"
    "vt.default_grn=0x4c,0x6c,0xdf,0xee,0xb6,0x81,0xc3,0xff,0x83,0x54,0xda,0xee,0xc3,0x81,0x97,0xff"
    "vt.default_blu=0x4c,0x6c,0x4c,0x77,0x4f,0xf4,0xff,0xff,0xa7,0x6d,0xee,0x77,0x5c,0xf4,0xff,0xff"
  ];

  boot.loader.grub.splashImage = lib.mkIf config.boot.loader.grub.enable ./assets/grub-splash.jpg;
}
