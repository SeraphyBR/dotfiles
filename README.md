# SeraphyBR dotfiles

Personal dotfiles and NixOS configurations for multiple hosts.

## Ricing profiles

- [Ricing profile index](ricing/README.md)
- [Awesome Legacy](ricing/awesome-legacy/README.md): the existing X11 setup, preserved as a selectable profile while it is migrated to flakes.
- [GNOME Default](ricing/gnome-default/README.md): the VMware host's current desktop profile.

## NixOS hosts

- [Host index](nix/hosts/README.md)
- [VMware aarch64](nix/hosts/vmware/README.md) (`nixosConfigurations.vmware`)
- [Y530 x86_64](nix/hosts/y530/README.md) (`nixosConfigurations.y530`)

## Nix internals

- [Shared modules](nix/modules/README.md)
- [Package overlays](nix/overlays/README.md)

See [the architecture notes](docs/architecture.md) for the boundaries between hardware, profiles, and shared programs.
