# SeraphyBR Dotfiles

Multi-host NixOS flake and desktop dotfiles repository.

## Structure

- [`ricing/`](ricing/README.md) — Desktop profiles, profile-scoped packages, dotfiles, scripts, and assets
  - [`ricing/awesome-legacy/`](ricing/awesome-legacy/README.md) — Legacy X11 / AwesomeWM setup with custom dotfiles and scripts
  - [`ricing/gnome-default/`](ricing/gnome-default/README.md) — GNOME Shell + GDM desktop profile
- [`nix/hosts/`](nix/hosts/README.md) — Machine-specific NixOS configurations (`nixosConfigurations.<host>`)
  - [`nix/hosts/vmware/`](nix/hosts/vmware/README.md) — `aarch64-linux` VMware guest (GNOME base + Awesome Legacy specialisation)
  - [`nix/hosts/y530/`](nix/hosts/y530/README.md) — `x86_64-linux` Lenovo Legion Y530 (Awesome Legacy base + `gamer-nvidia` specialisation)
- [`nix/modules/`](nix/modules/README.md) — Shared NixOS and Home Manager modules
- [`nix/overlays/`](nix/overlays/README.md) — Nixpkgs overlays and pinned overrides
- [`home/`](home/) — Shared user assets (wallpapers and Zed config)
- [`docs/`](docs/README.md) — Architecture notes and documentation assets

## Flake targets

```sh
# Validate configuration build without switching
nixos-rebuild dry-build --flake .#vmware
nixos-rebuild dry-build --flake .#y530

# Apply locally on the target host
sudo nixos-rebuild switch --flake .#<host>
```

See [Architecture](docs/architecture.md) for ownership boundaries and submodule rules.
