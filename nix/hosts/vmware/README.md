# VMware Guest (`vmware`)

![VMware logo](../../../docs/assets/logos/vmware.svg)

NixOS guest configuration exposed as `nixosConfigurations.vmware`. Runs [`noctalia-umbriel`](../../../ricing/noctalia-umbriel/README.md) as the default boot desktop and exposes [`gnome-default`](../../../ricing/gnome-default/README.md) and [`awesome-legacy`](../../../ricing/awesome-legacy/README.md) as boot specialisations.

## Specifications

| Item | Value |
| --- | --- |
| VM name | `NixOS The Great` |
| Architecture | `aarch64-linux` |
| CPU | 5 processor cores |
| Memory | 10,240 MB (10 GiB) |
| Virtual disk | 23.2 GB currently used (no snapshots) |
| NixOS release | `26.11` (Zokor, Linux `6.18.66`) |
| `system.stateVersion` | `26.11` |
| Hostname | `nixos` |
| Hypervisor | VMware Fusion `26.0.1` (build `25689522`, Apple Silicon) (`virtualisation.vmware.guest.enable = true`, `open-vm-tools 13.1.0`) |
| Virtual GPU | `vmwgfx` (`SVGA3D` v3, `3D`/`DX3`, `SM_5_1X`, 4,096 MB VRAM) — OpenGL `4.3` / OpenGL ES `3.1` / EGL `1.5` (GBM, Mesa `26.3.1`) |
| Bootloader | `systemd-boot` (EFI) |
| Filesystems | Btrfs (`/`, `/home`, `/nix`), FAT32 (`/boot`), separate swap device |
| Default desktop | `noctalia-umbriel` (Wayland: Noctalia v5 + Umbriel + Luciole + Noctalia Greeter) |
| Specialisations | `gnome-default` (GNOME Shell + GDM), `awesome-legacy` (AwesomeWM via TTY + `startx`) |

## Configuration layout

- [`configuration.nix`](configuration.nix) — Host entrypoint composing [`nixos/common.nix`](../../modules/nixos/common.nix) with the local host modules (desktop ricing is selected in [`flake.nix`](../../../flake.nix)).
- [`boot.nix`](boot.nix) — EFI `systemd-boot` bootloader configuration.
- [`hardware.nix`](hardware.nix) — Generated VMware hardware and Btrfs/FAT32/swap filesystem definitions.
- [`network.nix`](network.nix) & [`users.nix`](users.nix) — Hostname (`nixos`) and `seraphybr` account groups.
- [`packages.nix`](packages.nix) & [`services.nix`](services.nix) — `fuse3`, printing, Tailscale, VMware guest tools, `[resolutionKMS]` `tools.conf`, `WLR_NO_HARDWARE_CURSORS=1`, and the `vmware-vmblock-fuse` `systemd.mounts` workaround.
- [`home.nix`](home.nix) — Uses `home.stateVersion = "26.11"` and imports [`home/common.nix`](../../modules/home/common.nix).
- **Extra ricing specialisations**: Composed in [`flake.nix`](../../../flake.nix) via `defaultRicing = "noctalia-umbriel"` and `extraRicings = [ "gnome-default" "awesome-legacy" ]` (`inheritParentConfig = false`), keeping all three profiles completely isolated without `mkForce` overrides and writing `/etc/specialisation` for [`nh`](https://github.com/nix-community/nh) detection.

## Wayland compositor requirements

Standalone Wayland compositors (`wlroots`/Umbriel, Niri, Hyprland) and OpenGL ES shells (such as Noctalia v5) require the following guest capabilities on VMware Fusion:

- **3D acceleration (`SVGA3D`)**: Enable **Accelerate 3D graphics** in VMware Fusion display settings so `vmwgfx` exposes `/dev/dri/card0`, `/dev/dri/renderD128`, `SVGA version 3`, `3D`/`DX3`, and `SM_5_1X` (OpenGL ES 3.1 over GBM). Note that Mesa's `svga` driver reports `Accelerated: no` in `glxinfo -B` even when host-backed `SVGA3D` is active; confirm via `journalctl -b -k | grep vmwgfx` and `eglinfo -B`.
- **`wlroots_0_20` DMA-BUF handle workaround**: `vmwgfx` imports surface-backed DMA-BUFs as TTM handles rather than GEM handles, causing `drmCloseBufferHandle` to fail with `EINVAL` and crash GPU-accelerated Wayland clients (`protocol error 7`). [`configuration.nix`](configuration.nix) imports [`wlroots-vmwgfx.nix`](../../overlays/wlroots-vmwgfx.nix) to fall back to `DRM_VMW_UNREF_SURFACE` (see [hyprwm/aquamarine#360](https://github.com/hyprwm/aquamarine/issues/360) and [AUR `wlroots0.20-vmwgfx`](https://aur.archlinux.org/packages/wlroots0.20-vmwgfx)).
- **Hardware cursor plane workaround**: `vmwgfx` cursor plane quirks on standalone compositors require software cursors:
  - `wlroots` / Umbriel: `WLR_NO_HARDWARE_CURSORS=1`
  - Niri: `debug { disable-cursor-plane }`
  - Hyprland: `cursor:no_hardware_cursors = true`
- **Dynamic window resize**: Standalone Wayland compositors need `/etc/vmware-tools/tools.conf` configured with `[resolutionKMS]` → `enable=true` plus the `vmware-wayland-autoresize` user service in [`services.nix`](services.nix), which listens to DRM hotplug events (`udevadm monitor -s drm`), reads the updated mode from `/sys/class/drm/card0-Virtual-1/modes`, and applies it via `wlr-randr --output Virtual-1 --custom-mode`.
- **Clipboard sync**: Run `vmtoolsd -n vmusr` alongside `wl-clipboard` for host ↔ guest clipboard sharing in standalone Wayland sessions.
- **Audio headroom (PipeWire)**: VMware Fusion's virtual `snd_hda_intel` has a `64 KiB` ALSA prealloc buffer (`8192` frames at `S32LE` stereo), which deadlocks (`avail = 0`) against WirePlumber's built-in `alsa-vm.conf` (`api.alsa.headroom = 8192`), triggering continuous `spa.audioconvert: out of buffers` loops and periodic video pauses. [`services.nix`](services.nix) overrides `alsa-vm.conf` (`z-vmware-alsa`) with `audio.format = "S16LE"` (`16384`-frame ring buffer), `api.alsa.headroom = 2048`, `api.alsa.period-size = 1024`, and `default.clock.min-quantum = 1024` (see [PipeWire Troubleshooting](https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Troubleshooting) and [NixOS Wiki: PipeWire](https://wiki.nixos.org/wiki/PipeWire)).
- **Compositor offscreen effects**: `vmwgfx` rejects `umbrielfx` offscreen effect framebuffers (`fx_framebuffer.c` / `gbm_bo_create`), so `[appearance.blur]` and window popin animations (`[animation.windows_in]` / `[animation.windows_out]`) are kept disabled to avoid allocation error bursts.

---

VMware logo source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Vmware.svg).
