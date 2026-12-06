# VMware guest system configuration.
{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../overlays/awesome-pinned.nix
    ../../../ricing/gnome-default/system.nix
  ];

  fonts.packages = with pkgs; [
    fira-code
    nerd-fonts.fira-code
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.tailscale.enable = true;

  users.users.seraphybr = {
    isNormalUser = true;
    description = "SeraphyBR";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };

  programs.neovim.enable = true;
  programs.zsh.enable = true;

  virtualisation.vmware.guest.enable = true;
  virtualisation.vmware.guest.headless = false;

  # Preserve VMware FUSE vmblock mount across desktop specialisations.
  systemd.mounts = lib.mkForce [
    {
      what = "tmpfs";
      where = "/run/initramfs";
      type = "tmpfs";
      options = "mode=0700";
    }
    {
      what = "tmpfs";
      where = "/run/wrappers";
      type = "tmpfs";
      options = "nodev,mode=755,size=${config.security.wrapperDirSize}";
    }
    {
      description = "VMware vmblock fuse mount";
      documentation = [
        "https://github.com/vmware/open-vm-tools/blob/master/vmblock-fuse/design.txt"
      ];
      unitConfig.ConditionVirtualization = "vmware";
      what = "${pkgs.open-vm-tools}/bin/vmware-vmblock-fuse";
      where = "/run/vmblock-fuse";
      type = "fuse3";
      options = "subtype=vmware-vmblock,default_permissions,allow_other";
      wantedBy = [ "multi-user.target" ];
    }
  ];

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    fuse3
    git
    vim
    wget
    kitty.terminfo
  ];

  services.openssh.enable = true;

  system.stateVersion = "26.11";

  # Keep GNOME as the default boot entry and expose Awesome Legacy as a specialisation.
  specialisation.awesome-legacy.configuration = {
    imports = [ ../../../ricing/awesome-legacy/system.nix ];

    services.displayManager.gdm.enable = lib.mkForce false;
    services.desktopManager.gnome.enable = lib.mkForce false;
    # Auto-login when booting the Awesome Legacy test specialisation.
    services.displayManager.autoLogin = {
      enable = true;
      user = "seraphybr";
    };

    services.xserver.xkb.layout = lib.mkForce "br,us";
    services.xserver.xkb.variant = lib.mkForce "abnt2,intl";
    services.xserver.xkb.options = lib.mkForce "grp:shifts_toggle";

    home-manager.users.seraphybr.imports = [
      ../../../ricing/awesome-legacy/home.nix
    ];
  };
}
