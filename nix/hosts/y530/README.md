# Lenovo Legion Y530

![Lenovo Legion logo](https://commons.wikimedia.org/wiki/Special:FilePath/Lenovo%20Legion%20Logo.png)

The repository identifies this computer as a Lenovo Legion Y530-15ICH, machine type 81GT. The exact hardware values below come from the saved Neofetch screenshot, not from a live reading of the currently unavailable laptop.

## Recorded hardware

| Item | Recorded value |
| --- | --- |
| Model | Lenovo Legion Y530-15ICH, machine type 81GT |
| CPU | Intel Core i5-8300H, 4 cores / 8 threads |
| Memory | 7,838 MiB reported by Neofetch (8 GiB installed) |
| Integrated GPU | Intel UHD Graphics 630 |
| Discrete GPU | NVIDIA GeForce GTX 1050 Mobile |
| Display | 1920×1080 |
| Architecture | `x86_64-linux` |
| NixOS state version | `20.03` in the preserved configuration |
| Storage | Btrfs system and home subvolumes; exact device capacities are not captured here |
| Logitech G810 | Custom LED profile preserved under [`hardware/g810-led/`](hardware/g810-led/) |

The screenshot dates from the old NixOS 21.11 environment, so it is evidence of the laptop's recorded hardware, not a claim about its current operating state.

![Saved Y530 Neofetch and Awesome desktop screenshot](../../../docs/assets/screenshots/1.png)

The Lenovo Y530-15ICH PSREF lists multiple factory combinations. It includes i5-8300H and i7-8750H processors, up to 16 GB DDR4-2666 memory, and several NVIDIA GPU options; the screenshot above narrows this unit to the i5 / GTX 1050 combination. See [Lenovo's official Y530-15ICH platform specifications](https://psref.lenovo.com/syspool/Sys/PDF/Legion/Lenovo_Legion_Y530_15ICH/Lenovo_Legion_Y530_15ICH_Spec.pdf).

The Y530 is declared as `nixosConfigurations.y530` in the flake with its own hardware, bootloader, `stateVersion`, and gamer-NVIDIA specialisation. The old GNOME and Sway specialisations were removed from the active host setup. The laptop being unavailable prevents live testing and activation, not keeping its configuration reproducible in the repository.

The G810 profile is hardware-specific data retained with this host. The current NixOS modules do not install or apply `g810-led`; that integration can be reviewed when the laptop is available.

Logo source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Lenovo_Legion_Logo.png).
