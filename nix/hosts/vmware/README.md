# VMware NixOS host

![VMware logo](https://commons.wikimedia.org/wiki/Special:FilePath/Vmware.svg)

This is the aarch64 NixOS guest. GNOME is the normal desktop; Awesome Legacy is an optional specialisation for recovering and testing the older setup.

## Declared and observed details

| Item | Current record |
| --- | --- |
| Architecture | `aarch64-linux` |
| NixOS release | 26.11.937 (Zokor), recorded on 2026-12-06 |
| System state version | `26.11` |
| Hypervisor | VMware; guest tools enabled |
| Hostname | `nixos` |
| Boot | EFI with systemd-boot |
| Filesystems | Btrfs for `/`, `/home`, `/nix`; EFI system partition at `/boot`; separate swap device |
| Desktop | GNOME by default; Awesome Legacy specialisation |
| vCPU / RAM / virtual disk size | Not declared in this repository; read the VMware VM settings before recording exact values |

The NixOS hardware file describes devices and filesystem identifiers, but VMware controls the assigned CPU and memory. Those limits cannot be inferred from the guest configuration.

## Session evidence

Session screenshots used during validation are kept outside this repository. They verify a session visually but do not report the VM's resource allocation.

VMware logo source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Vmware.svg).
