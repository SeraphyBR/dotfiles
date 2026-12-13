# Hosts

Each directory under `nix/hosts/` defines one target machine exposed via `nixosConfigurations.<name>` or `darwinConfigurations.<name>` in [`flake.nix`](../../flake.nix).

Host directories own hardware definitions, filesystems, bootloader configuration, host services, networking, user accounts, and `system.stateVersion`. Linux desktop environments and profile dotfiles live separately under [`ricing/`](../../ricing/README.md) and are selected per host in [`flake.nix`](../../flake.nix) (`defaultRicing` and `extraRicings`).

## Configured hosts

| Host | Output | Architecture | Default desktop | Specialisations |
| --- | --- | --- | --- | --- |
| [`vmware/`](vmware/README.md) | `nixosConfigurations.vmware` | `aarch64-linux` | `noctalia-umbriel` | `gnome-default`, `awesome-legacy` |
| [`y530/`](y530/README.md) | `nixosConfigurations.y530` | `x86_64-linux` | `awesome-legacy` | `gamer-nvidia` |
| [`macbook/`](macbook/README.md) | `darwinConfigurations.macbook` | `aarch64-darwin` | macOS (`nix-darwin` + AeroSpace) | — |
