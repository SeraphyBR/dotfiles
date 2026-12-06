# Lenovo Legion Y530 (`y530`)

![Lenovo Legion logo](https://commons.wikimedia.org/wiki/Special:FilePath/Lenovo%20Legion%20Logo.png)

NixOS host configuration exposed as `nixosConfigurations.y530`. Uses [`awesome-legacy`](../../../ricing/awesome-legacy/README.md) as the base desktop and provides a host-specific `gamer-nvidia` boot specialisation.

## Hardware specifications

| Item | Value |
| --- | --- |
| Model | Lenovo Legion Y530-15ICH (Machine Type `81GT`) |
| Architecture | `x86_64-linux` |
| CPU | Intel Core i5-8300H (4 cores / 8 threads) |
| Memory | 8 GiB (7,838 MiB reported by Neofetch) |
| Integrated GPU | Intel UHD Graphics 630 |
| Discrete GPU | NVIDIA GeForce GTX 1050 Mobile |
| Display | 1920×1080 |
| Storage | Btrfs (`/` and `/home` subvolumes), ext4 (`/boot`), FAT32 (`/boot/efi`), `zramSwap` (`zstd`) |
| `system.stateVersion` | `20.03` |

Hardware details above match the saved Neofetch screenshot below and the [Lenovo Legion Y530-15ICH PSREF](https://psref.lenovo.com/syspool/Sys/PDF/Legion/Lenovo_Legion_Y530_15ICH/Lenovo_Legion_Y530_15ICH_Spec.pdf).

![Y530 Neofetch and Awesome desktop screenshot](../../../docs/assets/screenshots/1.png)

## Configuration layout

- [`configuration.nix`](configuration.nix) — Host entrypoint composing hardware, network, boot, services, packages, Home Manager, [`awesome-pinned.nix`](../../overlays/awesome-pinned.nix), [`ricing/awesome-legacy/system.nix`](../../../ricing/awesome-legacy/system.nix), and local specialisations.
- [`boot.nix`](boot.nix) — `linuxPackages_latest` kernel and GRUB 2 EFI bootloader with OS prober.
- [`hardware.nix`](hardware.nix) — Intel microcode, Bluetooth, `xpadneo`, Steam hardware, `modesetting` Xorg driver, `zramSwap`, periodic `fstrim`, and Btrfs mount definitions.
- [`nvidia.nix`](nvidia.nix) & [`specialisations.nix`](specialisations.nix) — `gamer-nvidia` specialisation enabling NVIDIA PRIME sync (`PCI:1:0:0` / `PCI:0:2:0`), `nvidia` Xorg driver, and composition pipeline tear prevention.
- [`packages.nix`](packages.nix) & [`services.nix`](services.nix) — Host-wide developer toolchains (C/C++, Rust, Node.js), Docker, libvirtd, Steam, Wireshark, PipeWire, SSH, Bluetooth, and PostgreSQL.
- [`hardware/g810-led/profile`](hardware/g810-led/profile) — Preserved Logitech G810 RGB keyboard profile (reference asset; not yet applied by a NixOS module).

---

Logo source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Lenovo_Legion_Logo.png).
