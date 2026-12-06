# VMware Guest (`vmware`)

![VMware logo](https://commons.wikimedia.org/wiki/Special:FilePath/Vmware.svg)

NixOS guest configuration exposed as `nixosConfigurations.vmware`. Runs [`gnome-default`](../../../ricing/gnome-default/README.md) as the default boot desktop and exposes [`awesome-legacy`](../../../ricing/awesome-legacy/README.md) as a boot specialisation.

## Specifications

| Item | Value |
| --- | --- |
| VM name | `NixOS The Great` |
| Architecture | `aarch64-linux` |
| CPU | 5 processor cores |
| Memory | 6,144 MB (6 GiB) |
| Virtual disk | 23.2 GB currently used (no snapshots) |
| NixOS release | `26.11` (Zokor, Linux `6.18.66`) |
| `system.stateVersion` | `26.11` |
| Hostname | `nixos` |
| Hypervisor | VMware Fusion (`virtualisation.vmware.guest.enable = true`) |
| Bootloader | `systemd-boot` (EFI) |
| Filesystems | Btrfs (`/`, `/home`, `/nix`), FAT32 (`/boot`), separate swap device |
| Default desktop | `gnome-default` (GNOME Shell + GDM) |
| Specialisations | `awesome-legacy` (AwesomeWM + LightDM) |

## Host-specific notes

- **VMware FUSE mount (`vmblock-fuse`)**: [`configuration.nix`](configuration.nix) declares explicit `systemd.mounts` for `/run/initramfs`, `/run/wrappers`, and `/run/vmblock-fuse` (`type = "fuse3"`) so shared folders/drag-and-drop FUSE mounts stay functional across generations.
- **`awesome-legacy` specialisation**: Disables GDM/GNOME (`lib.mkForce false`), sets Brazilian ABNT2 + US Intl XKB layout (`grp:shifts_toggle`), enables LightDM auto-login for `seraphybr`, and imports [`ricing/awesome-legacy/home.nix`](../../../ricing/awesome-legacy/home.nix).
- **Home Manager**: Uses `home.stateVersion = "26.11"`, installs base CLI utilities (`git`, `ripgrep`, `fd`, `bat`, `eza`, `htop`, `jq`, `wget`, `curl`), enables Neovim as the default editor, and imports [`common-dotfiles.nix`](../../modules/home/common-dotfiles.nix).

---

VMware logo source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Vmware.svg).
