# Agent Guidelines

Read [`README.md`](README.md) and [`docs/architecture.md`](docs/architecture.md) for the current layout before structural edits.

## Repository boundaries

- **`flake.nix`** is the composition root: `ricings` registers Linux desktop profiles, `mkHost` wires each NixOS host's `defaultRicing` and `extraRicings` (specialisations with `inheritParentConfig = false`), and `mkDarwinHost` wires macOS hosts (`darwinConfigurations`).
- **`nix/hosts/<host>/`** owns hardware and machine identity only:
  - NixOS hosts follow `configuration.nix`, `boot.nix`, `hardware.nix`, `network.nix`, `packages.nix`, `services.nix`, `users.nix`, `home.nix`, plus optional host-only modules such as `nvidia.nix` and `specialisations.nix`.
  - macOS (`nix-darwin`) hosts follow `configuration.nix`, `defaults.nix`, `homebrew.nix`, `home.nix`, and `home/` (host-specific dotfiles).
  - Do not import `ricing/` profiles inside host configs or on Darwin hosts; select Linux profiles in `flake.nix`.
  - Never share `hardware.nix`, filesystem UUIDs, `system.stateVersion`, or `home.stateVersion` between hosts.
- **`ricing/<profile>/`** owns self-contained Linux/NixOS desktop environments: `system.nix` (entrypoint importing any profile overlays and `./home.nix`), `programs.nix`, `home.nix`, `home/`, `scripts/`, and `assets/`.
- **`nix/modules/`** holds modules intentionally shared across hosts (`nixos/common.nix`, `nixos/dev.nix`, `nixos/ai-tools.nix`, `darwin/common.nix`, `home/common.nix`). Package availability is decoupled from dotfile ownership (e.g., Zsh, Neovim, and Kitty are global, while their legacy configs belong to `ricing/awesome-legacy/`).
- **`nix/overlays/`** holds pinned package overrides (`awesome-pinned.nix`, `vimix-gtk-themes.nix`, `wlroots-vmwgfx.nix`).
- **`home/`** holds shared non-profile user assets (`wallpapers/`, `.config/zed/`, `.config/kitty/themes/`, `.config/noctalia/palettes/`, `.t3/themes/`).

## Multi-architecture & Flake rules

- `vmware` (`aarch64-linux`), `y530` (`x86_64-linux`), and `macbook` (`aarch64-darwin`) evaluate against the same pinned 26.11 flake inputs (`nixpkgs`, `home-manager`, `nix-darwin`).
  - Gate `x86_64`-only packages and options (such as `steam`, `discord`, `insomnia`) with `pkgs.stdenv.hostPlatform.isx86_64`.
  - Gate Linux- or Darwin-only options/packages in shared Home Manager modules (`nix/modules/home/common.nix`, such as `xdg.userDirs` or Nixpkgs `kitty`) with `pkgs.stdenv.hostPlatform.isLinux` / `pkgs.stdenv.hostPlatform.isDarwin`.
  - Prefer shallow Git URLs (`git+https://...?ref=...&shallow=1`) or `github:` over mutable branch tarballs (`archive/refs/heads/...tar.gz`) so `flake.lock` always pins an immutable `rev`.
- Git-based flakes evaluate only tracked files; stage new or moved paths before evaluating. Preserve Git submodules (`self.submodules = true`) consistently across `.gitmodules`, gitlinks, and `.git/modules`.
- Do not update `flake.lock`, overlays, or submodule pins during unrelated refactors.
- Never commit real credentials, tokens, or private keys. Simple bootstrap `initialPassword` values in `nix/hosts/y530/users.nix` are intentional under `users.mutableUsers = true` (changed via `passwd` after installation).

## Live host & workflow rules

- Repository edits do not authorize applying changes to a live host. Do not run `nixos-rebuild switch`, `darwin-rebuild switch`, reboot, kill sessions, or partition/format disks unless explicitly requested.
- `ssh nixos` may be used for read-only Nix queries or `nix eval` validation against temporary `/tmp` copies (always clean up temporary files afterwards).
- When the user says they will handle VM login, pause and ask whether they have finished logging in before capturing screenshots or acting on the graphical session.
- Do not push to remotes unless explicitly asked.

## Documentation

- Keep READMEs and `docs/` in concise, technical English without chat-like disclaimers or process narration.
- Store all README logos and screenshots locally under `docs/assets/` (`docs/assets/logos/`, `docs/assets/screenshots/`) instead of hotlinking external URLs; do not commit temporary HTML previews or runtime evidence screenshots.
