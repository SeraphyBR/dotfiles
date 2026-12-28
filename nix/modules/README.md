# Nix Modules

Shared NixOS, Darwin, and Home Manager modules imported across hosts.

## NixOS modules (`nixos/`)

- [`nixos/common.nix`](nixos/common.nix) — Shared system defaults: flakes, `allowUnfree`, [`nh`](https://github.com/nix-community/nh) (`NH_FLAKE=/home/seraphybr/Git/dotfiles`, `NH_ASK=1`), locale/timezone, NetworkManager, PipeWire, OpenSSH, Zsh, Neovim, shared fonts, global CLI tools (including `fastfetch`), and dev toolchains.
- [`nixos/dev.nix`](nixos/dev.nix) — Global development toolchains (C/C++, Rust, Nix `nil`/`nixfmt`, Node.js, Java) imported by `nixos/common.nix`.
- [`nixos/ai-tools.nix`](nixos/ai-tools.nix) — Opt-in AI coding agents (`antigravity-cli`, `t3code`, `t3code-desktop`) via `numtide/llm-agents.nix` with isolated Numtide binary cache (`cache.numtide.com`) and `programs.nix-ld`.

## Darwin modules (`darwin/`)

- [`darwin/common.nix`](darwin/common.nix) — Shared macOS `nix-darwin` defaults: flakes, `allowUnfree`, [`nh`](https://github.com/nix-community/nh) (`NH_FLAKE=/Users/seraphybr/Git/dotfiles`, `NH_ASK=1`), Touch ID `sudo` (`/etc/pam.d/sudo_local`), Homebrew `systemPath`, and system Zsh integration.

## Home Manager modules (`home/`)

- [`home/common.nix`](home/common.nix) — Cross-platform user defaults: Git identity + `gh` credential helper, global CLI utilities, Linux-gated XDG directories and Kitty binary, importing [`home/scripts/`](home/scripts/default.nix).
- [`home/scripts/default.nix`](home/scripts/default.nix) — Custom cross-platform helper scripts packaged via `writeShellApplication` (currently `nix-gh-token` for setting up `~/.config/nix/nix.conf`).

Host-specific configuration stays in [`nix/hosts/`](../hosts/README.md), and profile-specific desktop configuration lives in [`ricing/`](../../ricing/README.md).
