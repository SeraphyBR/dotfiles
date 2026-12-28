# Configuration Architecture

## Flake outputs

[`flake.nix`](../flake.nix) pins `nixpkgs` (`nixos-26.11`), `home-manager` (`release-26.11`), `nix-darwin` (`nix-darwin-26.11`), `luciole` (`noctalia-dev/luciole`), and `llm-agents` (`numtide/llm-agents.nix`, intentionally without `follows` so packages hit `cache.numtide.com`), enables Git submodules (`self.submodules = true`), and composes host hardware with desktop ricing profiles via `mkHost` (`defaultRicing` + `extraRicings` as clean NixOS specialisations with `inheritParentConfig = false`) plus macOS hosts via `mkDarwinHost`:

| Output | System | `defaultRicing` | `extraRicings` | Host specialisations |
| --- | --- | --- | --- | --- |
| `nixosConfigurations.vmware` | `aarch64-linux` | `noctalia-umbriel` | `gnome-default`, `awesome-legacy` | — |
| `nixosConfigurations.y530` | `x86_64-linux` | `awesome-legacy` | — | `gamer-nvidia` |
| `darwinConfigurations.macbook` | `aarch64-darwin` | — (`nix-darwin` + Home Manager) | — | — |

## Directory boundaries

- [`nix/hosts/`](../nix/hosts/README.md) — Machine facts: hardware definitions (`hardware.nix`), filesystems, bootloader, kernel/GPU drivers, host services, networking, users, host packages, and `system.stateVersion`. Hosts do not import desktop ricings directly; [`flake.nix`](../flake.nix) composes them. Hardware files and state versions are never shared across hosts.
- [`ricing/`](../ricing/README.md) — Self-contained desktop profiles:
  - `system.nix` — Profile entrypoint: display manager or `startx`, window manager or desktop environment, overlays, XKB defaults, system-level visual config, and automatic Home Manager profile import (`./home.nix`).
  - `programs.nix` — Profile-specific user applications.
  - `home.nix` — Home Manager theming, dotfile links, and declarative script/wallpaper links.
  - `home/`, `scripts/`, `assets/` — Non-Nix dotfiles, helper scripts, and profile artwork.
- [`nix/modules/`](../nix/modules/README.md) — Shared NixOS ([`nixos/common.nix`](../nix/modules/nixos/common.nix), [`nixos/dev.nix`](../nix/modules/nixos/dev.nix), [`nixos/ai-tools.nix`](../nix/modules/nixos/ai-tools.nix)), Darwin ([`darwin/common.nix`](../nix/modules/darwin/common.nix)), and cross-platform Home Manager ([`home/common.nix`](../nix/modules/home/common.nix)) modules imported across hosts.
- [`nix/overlays/`](../nix/overlays/README.md) — Nixpkgs overlays and pinned package derivations.
- [`home/`](../home/) — Shared user assets outside individual ricing profiles (wallpapers and Zed config).
- [`docs/`](README.md) — Markdown architecture docs and README image assets.

## Package availability vs. dotfile ownership

Global or shared package installation is kept separate from legacy dotfile ownership:

- **Zsh**, **Neovim**, **Fastfetch**, **[`nh`](https://github.com/nix-community/nh)**, and dev toolchains are enabled globally via [`nixos/common.nix`](../nix/modules/nixos/common.nix) (with `nh` also enabled on macOS via [`darwin/common.nix`](../nix/modules/darwin/common.nix)), and **Kitty** plus base CLI tools are installed globally via [`home/common.nix`](../nix/modules/home/common.nix). All NixOS specialisations write `/etc/specialisation` so `nh os switch` preserves the booted specialisation.
- Their customized configs (`.zshrc`, `.zshenv`, `.zlogin`, `.p10k.zsh`, `kitty.conf`, `nvim/`) belong exclusively to [`awesome-legacy`](../ricing/awesome-legacy/README.md), alongside `awesome`, `rofi`, `ranger`, `cava`, `mpd`, `ncmpcpp`, `zathura`, `qutebrowser`, and legacy scripts.
- [`awesome-legacy/home.nix`](../ricing/awesome-legacy/home.nix) and [`awesome-legacy/programs.nix`](../ricing/awesome-legacy/programs.nix) gate these dotfiles and packages on `osConfig.services.xserver.windowManager.awesome.enable` so they do not leak into other desktop profiles.

## Flake evaluation and submodules

- Git-based flakes evaluate only files known to Git; stage new or moved files (`git add`) before running `nixos-rebuild`.
- Because `flake.nix` sets `self.submodules = true`, external dependencies (`bling`, `ranger_devicons`, `wallblur`) must stay consistent across [`.gitmodules`](../.gitmodules), gitlinks, and local `.git/modules` metadata.
- Update pins (`flake.lock`, `.gitmodules`, [`awesome-pinned.nix`](../nix/overlays/awesome-pinned.nix)) intentionally and separately from structural refactors.
