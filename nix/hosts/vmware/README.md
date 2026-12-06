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
| Specialisations | `awesome-legacy` (AwesomeWM via TTY + `startx`) |

## Configuration layout

- [`configuration.nix`](configuration.nix) — Host entrypoint composing [`nixos/common.nix`](../../modules/nixos/common.nix) with the local host modules (desktop ricing is selected in [`flake.nix`](../../../flake.nix)).
- [`boot.nix`](boot.nix) — EFI `systemd-boot` bootloader configuration.
- [`hardware.nix`](hardware.nix) — Generated VMware hardware and Btrfs/FAT32/swap filesystem definitions.
- [`network.nix`](network.nix) & [`users.nix`](users.nix) — Hostname (`nixos`) and `seraphybr` account groups.
- [`packages.nix`](packages.nix) & [`services.nix`](services.nix) — `fuse3`, printing, Tailscale, VMware guest tools, and the `vmware-vmblock-fuse` `systemd.mounts` workaround.
- [`home.nix`](home.nix) — Uses `home.stateVersion = "26.11"`, imports [`home/common.nix`](../../modules/home/common.nix), and defines VMware `rebuild`/`update` aliases.
- **`awesome-legacy` specialisation**: Composed in [`flake.nix`](../../../flake.nix) via `extraRicings = [ "awesome-legacy" ]` (`inheritParentConfig = false`), keeping `gnome-default` and `awesome-legacy` completely isolated without `mkForce` overrides.

---

VMware logo source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Vmware.svg).
