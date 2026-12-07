# Host-specific services and VMware guest integration.
{ config, lib, pkgs, ... }:

{
  services.xserver.xkb = {
    layout = lib.mkDefault "us";
    variant = lib.mkDefault "";
  };

  services.printing.enable = true;
  services.tailscale.enable = true;

  virtualisation.vmware.guest.enable = true;
  virtualisation.vmware.guest.headless = false;

  # Enable KMS resolution updates for standalone Wayland compositors in VMware Fusion.
  environment.etc."vmware-tools/tools.conf".text = ''
    [resolutionKMS]
    enable=true
  '';

  # Work around vmwgfx hardware cursor plane quirks in wlroots compositors and greeters.
  environment.variables.WLR_NO_HARDWARE_CURSORS = "1";

  environment.systemPackages = [ pkgs.wlr-randr ];

  # Ensure vmwgfx DRM nodes exist before vmtoolsd initializes resolutionKMS.
  systemd.services.vmware.after = [ "systemd-udev-settle.service" ];

  # Apply VMware Fusion's updated preferred mode on DRM hotplug in wlroots sessions.
  systemd.user.services.vmware-wayland-autoresize = {
    description = "Sync Wayland output mode on VMware Fusion window resize";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    unitConfig.ConditionVirtualization = "vmware";
    serviceConfig = {
      ExecStart = pkgs.writeShellScript "vmware-wayland-autoresize" ''
        [ -n "''${WAYLAND_DISPLAY:-}" ] || exit 0
        ${pkgs.systemd}/bin/udevadm monitor --udev -s drm | while IFS= read -r line; do
          case "$line" in
            *"change"*"/drm/card"*)
              ${pkgs.wlr-randr}/bin/wlr-randr --output Virtual-1 --preferred 2>/dev/null || true
              ;;
          esac
        done
      '';
      Restart = "on-failure";
      RestartSec = 2;
    };
  };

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
}
