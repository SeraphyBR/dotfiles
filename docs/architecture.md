# Configuration architecture

## Flake outputs

The root `flake.nix` declares two NixOS systems:

| Output | System | Base/profile |
| --- | --- | --- |
| `nixosConfigurations.vmware` | `aarch64-linux` | GNOME base with an Awesome Legacy specialisation |
| `nixosConfigurations.y530` | `x86_64-linux` | Awesome Legacy base with a host-specific `gamer-nvidia` specialisation |

Both hosts use their own hardware modules and `system.stateVersion`. The Y530 configuration stays in the Flake even while the laptop is unavailable; its current hardware declarations are preserved and will need a local dry build and later a live check when the machine is accessible.

## Ownership rules

- `nix/hosts/<host>/` owns machine hardware, generated device and filesystem data, bootloader, host services, and user settings specific to that host.
- `ricing/<profile>/system.nix` owns the desktop session and profile-level system appearance. `programs.nix` owns its app packages. `home.nix` links profile dotfiles and configures user appearance.
- `ricing/<profile>/home/` contains ordinary program configuration, not Nix expressions.
- `nix/modules/` contains shared modules only when multiple current hosts or profiles use the same behavior intentionally.
- `nix/overlays/` pins or modifies package derivations; package versions and forks should be reviewed alongside `flake.lock` and `.gitmodules`.
- `docs/assets/` holds README imagery. Screenshots captured as runtime evidence stay outside the repository.

## Profile-specific dotfiles

The executables for Zsh, Neovim, and Kitty may be installed globally. Their customized files belong to Awesome Legacy: Zsh startup files, Powerlevel10k, Neovim, Kitty, and Ranger configurations are linked only when Awesome is enabled. Qutebrowser and its configuration are also exclusive to Awesome Legacy.

The profile also owns Cava, MPD, Ncmpcpp, Rofi, Zathura, and their configuration, plus legacy scripts and the GRUB splash artwork. The splash applies only on a host using GRUB; TTY colors remain part of the profile.

Desktop variants that depend on host hardware stay in that host's `specialisations.nix`; the Y530 keeps only its gamer-NVIDIA variant. The old Y530 GNOME and Sway variants were removed from the active configuration.

## Flake source and submodules

Git-based Flakes evaluate files known to Git, so new files and moved paths must be staged before an evaluation can see them. The Flake enables submodules; moved submodules need matching paths in `.gitmodules` and valid local Git worktree metadata. Do not refresh package pins during unrelated organization changes.
