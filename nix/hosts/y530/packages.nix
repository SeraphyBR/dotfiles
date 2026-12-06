
# System-wide tools for the Y530. Desktop-specific applications live in the
# selected ricing profile.
{ config, pkgs, options,... }:

{
  nixpkgs.config.allowUnfree = true;
  # Virtualization section
  virtualisation.docker.enable = true;
  virtualisation.libvirtd.enable = true;

  # Security section
  security.apparmor.enable = true;
  security.polkit.enable = true;
  security.sudo.enable = false;
  security.pam.services.seraphybr.enableGnomeKeyring = true;

  programs.command-not-found.enable = true;
  programs.zsh.enable = true;
  programs.steam.enable = true;
  programs.java.enable = true;

  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark-qt;
  };

  environment.pathsToLink = [ "/libexec" ];

  environment.sessionVariables.TERMINAL = [ "kitty" ];
  environment.sessionVariables.EDITOR = [ "nvim" ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  #
  environment.systemPackages = with pkgs; [
    #terminal & tools
    neofetch htop git
    wget unzip eza pciutils unrar psmisc
    cmatrix iw lm_sensors fbcat

    #theme
    #editor/ide
    neovim

    #dev
    gcc zlib cmake musl clang clang-tools bzip2
    gnumake lua binutils.bintools gdb
    pkg-config 

    #rust dev
    rustup lldb rust-analyzer

    #node dev
    nodejs yarn

    #tools
    gparted jmtpfs

    #others
    polkit_gnome

    # For pactl with pipewire
    pulseaudio
  ];
}
