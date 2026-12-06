---
name: nixos-flake-maintenance
description: Use when editing this repository's NixOS Flake hosts, Home Manager modules, or desktop/ricing profiles.
---

# NixOS Flake maintenance for this repository

Read the root README and `docs/ricing-architecture.html` first. Inspect the affected host and profile files before editing; the tree is being migrated and may change.

## Repository boundaries

- Keep machine facts under `nix/hosts/<host>/`: generated hardware, filesystems, bootloader, host services, architecture, and that machine's `system.stateVersion`.
- Keep desktop behavior under `ricing/<profile>/`: desktop session, profile packages, Home Manager dotfiles, and profile assets.
- Keep shared packages and settings shared only when they are intentionally used across desktop profiles.
- Never share `hardware-configuration.nix`, filesystem UUIDs, or `system.stateVersion` between hosts.
- VMware uses GNOME as the normal desktop and Awesome Legacy as a selectable NixOS specialisation. Keep GNOME available as the known graphical recovery path while testing Awesome.
- The Y530 is a separate x86_64 host with its own hardware modules and `stateVersion = "20.03"`. Its Neofetch screenshot is the recorded source for its CPU, RAM, and GPU; do not substitute a generic Y530 SKU.

## Dotfile ownership

- Package availability and dotfile ownership are separate decisions. Zsh, Neovim, and Kitty can be installed globally while their current custom configuration belongs to Awesome Legacy.
- Keep the legacy Zsh files, Kitty configuration, Awesome, Rofi, Qutebrowser, Cava, MPD, Ncmpcpp, Neovim, Ranger, and Zathura configuration in `ricing/awesome-legacy/home/`.
- Do not link the Awesome profile's Qutebrowser or other legacy configuration into GNOME. The Awesome Home Manager module checks whether Awesome is enabled; preserve that condition for hosts with other desktop specialisations.
- Preserve ordinary wallpapers and user data according to the current architecture document; do not duplicate a source file to serve multiple profiles.

## Flakes and pinned sources

- Treat `flake.lock`, the Awesome overlay, and `.gitmodules` as versioned inputs. Inspect the current pin and fork before changing them; do not refresh pins as part of unrelated file moves.
- Git-based flakes only include files known to Git. Before evaluating a new file or moved path through the flake, ensure the paths and submodule changes are staged/tracked. Do not commit or push unless asked.
- Preserve external Awesome forks and submodules. After moving a submodule, verify `.gitmodules`, the gitlink path, and its worktree metadata together.
- Never place passwords, tokens, private keys, or unencrypted secrets in the flake or repository.

## Live systems and validation

- Repository edits do not authorize applying them to a running NixOS host. Do not rebuild, switch desktop sessions, kill processes, reboot, or format disks unless the user explicitly requests that action for the active task.
- Do not run tests or builds unless the user asks to test/verify. When requested, prefer evaluation or `dry-build` before activation and report what the command actually established.
- Keep documentation consistent with the checked-in host/profile configuration. Label facts from old screenshots as historical, and identify hardware values that are not confirmed.
