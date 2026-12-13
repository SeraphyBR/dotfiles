---
name: nixos-flake-maintenance
description: Step-by-step procedures for adding hosts, adding desktop ricing profiles, updating overlays/submodules, and validating this NixOS Flake repository.
---

# NixOS Flake Maintenance Playbook

Follow the repository invariants in `AGENTS.md` and `docs/architecture.md`.

## Adding a new ricing profile (e.g. Noctalia / Hyprland)

1. Create `ricing/<profile>/` with:
   - `system.nix` — profile entrypoint: display manager or session launcher, compositor/WM, profile overlays, system packages/services, and `home-manager.users.seraphybr.imports = [ ./home.nix ];`.
   - `programs.nix` — profile-specific Home Manager packages (guard x86-only apps with `lib.optionals pkgs.stdenv.hostPlatform.isx86_64`).
   - `home.nix` — imports `./programs.nix`, links raw configs from `./home/` and scripts from `./scripts/` via `xdg.configFile` / `xdg.dataFile`.
   - `README.md` — concise summary of the profile modules and stack.
2. Register `<profile> = ./ricing/<profile>/system.nix;` in `ricings` inside `flake.nix`.
3. Attach it to a host in `flake.nix` via `extraRicings` first (so the host keeps its working `defaultRicing` for recovery; `mkHost` builds each extra ricing with `inheritParentConfig = false`, requiring no `lib.mkForce` overrides).
4. Add a link to the new profile in `ricing/README.md` and the root `README.md`.

## Adding a new host

### NixOS host
1. Create `nix/hosts/<host>/` following the standard 8-file layout:
   `configuration.nix`, `boot.nix`, `hardware.nix`, `network.nix`, `packages.nix`, `services.nix`, `users.nix`, `home.nix`, plus `README.md`.
2. In `configuration.nix`, import `../../modules/nixos/common.nix` and the local host modules; set only that machine's `system.stateVersion`. Do not import any `ricing/` profile here.
3. In `home.nix`, import `../../modules/home/common.nix`, set `home.stateVersion`, and add host-specific shell aliases (`rebuild`, `update`).
4. Register the host in `flake.nix` using `mkHost { system; hostConfig; homeConfig; defaultRicing; extraRicings; }`.
5. Update `nix/hosts/README.md`, `docs/architecture.md`, and the root `README.md`.

### macOS (`nix-darwin`) host
1. Create `nix/hosts/<host>/` with `configuration.nix`, `defaults.nix`, `homebrew.nix`, `home.nix`, `home/`, and `README.md`.
2. In `configuration.nix`, import `../../modules/darwin/common.nix`, `./defaults.nix`, and `./homebrew.nix`; set `networking.hostName`, `system.primaryUser`, and `system.stateVersion`.
3. In `home.nix`, import `../../modules/home/common.nix`, set `home.stateVersion`, and add `rebuild`/`update` aliases.
4. Register the host in `flake.nix` using `mkDarwinHost { system; hostConfig; homeConfig; }`.
5. Update `nix/hosts/README.md`, `docs/architecture.md`, and the root `README.md`.

### Host README conventions
- Place a local logo under `docs/assets/logos/` (never hotlink Wikimedia/external URLs) directly below the H1 heading, with a `Logo source:` attribution footer at the bottom.
- Follow the consistent section structure: H1 + local logo -> short summary -> `## Hardware specifications` / `## Specifications` Markdown table -> `## Configuration layout` bullet list -> host-specific notes/usage.

## Maintaining overlays and submodules

- Inspect `flake.lock`, `nix/overlays/awesome-pinned.nix`, `nix/overlays/vimix-gtk-themes.nix`, `nix/overlays/wlroots-vmwgfx.nix`, and `.gitmodules` together before updating revisions.
- Keep user forks intact (`SeraphyBR/bling`, `SeraphyBR/wallblur`). After moving a submodule, verify `.gitmodules`, `git submodule status`, and `.git/modules`.
- When restoring a package dropped from `nixpkgs` (like `vimix-gtk-themes`), add a self-contained overlay under `nix/overlays/` and import it from the consuming ricing's `system.nix`.

## Read-only validation (local Nix or `ssh nixos`)

When validation is requested (or after structural/package changes):

1. **Full flake evaluation check** (read-only, no build or activation — run locally if `nix` is available, or against a temporary `/tmp` copy over `ssh nixos`):
   Evaluate all `drvPath` targets:
   - `darwinConfigurations.macbook.system.drvPath`
   - `nixosConfigurations.vmware.config.system.build.toplevel.drvPath`
   - `nixosConfigurations.vmware.config.specialisation.gnome-default.configuration.system.build.toplevel.drvPath`
   - `nixosConfigurations.vmware.config.specialisation.awesome-legacy.configuration.system.build.toplevel.drvPath`
   - `nixosConfigurations.y530.config.system.build.toplevel.drvPath`
   - `nixosConfigurations.y530.config.specialisation.gamer-nvidia.configuration.system.build.toplevel.drvPath`
   Always delete temporary files in `/tmp` afterwards if using `ssh nixos`.
2. Verify all relative Markdown links and local `docs/assets/` image references across `README.md`, `docs/`, `nix/`, `ricing/`, and `.agents/` resolve to existing paths.
