# NixOS hosts

Each subdirectory under `nix/hosts/` describes one physical or virtual machine. The Flake exposes these as `nixosConfigurations.<name>`.

Host directories own generated hardware configuration, filesystem identifiers, bootloader settings, machine services, network setup, host-wide packages, and `system.stateVersion`. These values are not shared between hosts. Their `configuration.nix` files compose those host facts with a ricing profile.

- [`vmware/`](vmware/README.md): aarch64 VMware guest; GNOME is the normal desktop and Awesome Legacy is an optional specialisation.
- [`y530/`](y530/README.md): x86_64 Lenovo Legion; retains the host's hardware and `stateVersion`, with the gamer-NVIDIA variant defined locally.

Desktop behavior belongs under [`../../ricing/`](../../ricing/README.md), even when a host selects that profile by default.
