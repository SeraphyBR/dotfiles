# Host-specific services and VMware guest integration.
{ config, lib, pkgs, ... }:

{
  services.xserver.xkb = {
    layout = lib.mkDefault "us";
    variant = lib.mkDefault "";
  };

  services.printing.enable = true;
  services.tailscale.enable = true;

  # Virtualized HDA audio in VMware Fusion (snd_hda_intel) has a 64 KiB ALSA prealloc
  # buffer (8192 frames at S32LE stereo). WirePlumber's built-in alsa-vm.conf sets
  # api.alsa.headroom = 8192 on VMware, which fills 100% of that buffer (avail = 0) and
  # causes continuous spa.audioconvert "out of buffers" loops and periodic video pauses.
  # Override it after alsa-vm.conf (z- prefix) with S16LE (16384-frame ring buffer) and
  # a safe 2048-frame headroom.
  # References:
  # - https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Troubleshooting
  # - https://wiki.nixos.org/wiki/PipeWire
  services.pipewire = {
    extraConfig.pipewire."98-vmware-clock" = {
      "context.properties" = {
        "default.clock.quantum" = 1024;
        "default.clock.min-quantum" = 1024;
        "default.clock.max-quantum" = 8192;
        "default.clock.quantum-limit" = 8192;
      };
    };

    extraConfig.pipewire-pulse."98-vmware-pulse" = {
      "pulse.properties" = {
        "pulse.min.quantum" = "1024/48000";
      };
    };

    wireplumber.extraConfig."z-vmware-alsa" = {
      "monitor.alsa.rules" = [
        {
          matches = [
            { "node.name" = "~alsa_output.*"; }
            { "node.name" = "~alsa_input.*"; }
          ];
          actions.update-props = {
            "audio.format" = "S16LE";
            "api.alsa.period-size" = 1024;
            "api.alsa.headroom" = 2048;
          };
        }
      ];
    };
  };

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

  # Apply VMware Fusion's updated kernel DRM mode on hotplug in wlroots sessions.
  # vmwgfx updates /sys/class/drm/card0-Virtual-1/modes line 1 via resolutionKMS,
  # while wlroots keeps its initial preferred mode cached unless --custom-mode is applied.
  # Automatically switch between 2x (Retina / HiDPI) and 1x (1080p / 2K 16:9 external)
  # based on mode dimensions, since vmwgfx reports 0mm x 0mm physical size.
  systemd.user.services.vmware-wayland-autoresize = {
    description = "Sync Wayland output mode and scale on VMware Fusion window resize";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    unitConfig.ConditionVirtualization = "vmware";
    serviceConfig = {
      ExecStart = pkgs.writeShellScript "vmware-wayland-autoresize" ''
        [ -n "''${WAYLAND_DISPLAY:-}" ] || exit 0
        last_mode=""
        sync_mode() {
          mode="$(${pkgs.coreutils}/bin/head -n1 /sys/class/drm/card0-Virtual-1/modes 2>/dev/null || true)"
          if [ -n "$mode" ] && [ "$mode" != "$last_mode" ]; then
            width="''${mode%%x*}"
            height="''${mode#*x}"
            height="''${height%%[^0-9]*}"
            scale="1"
            if [[ "$width" =~ ^[0-9]+$ && "$height" =~ ^[0-9]+$ ]]; then
              if (( height > 1500 || width > 2600 )); then
                scale="2"
              fi
            fi
            if ${pkgs.wlr-randr}/bin/wlr-randr --output Virtual-1 --custom-mode "$mode" --scale "$scale" 2>/dev/null; then
              last_mode="$mode"
            fi
          fi
        }
        sync_mode
        exec 3< <(${pkgs.systemd}/bin/udevadm monitor --udev -s drm)
        while IFS= read -r -u 3 line; do
          case "$line" in
            *"change"*"/drm/card"*)
              # Trailing 0.4s debounce: drain bursts of resize events before applying once.
              while IFS= read -r -t 0.4 -u 3 _; do :; done
              sync_mode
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
