# Nix Modules

Shared NixOS and Home Manager modules imported across hosts.

## NixOS modules (`nixos/`)

- [`nixos/common.nix`](nixos/common.nix) — Shared system defaults: flakes, `allowUnfree`, locale/timezone, NetworkManager, PipeWire, OpenSSH, Zsh, Neovim, shared fonts, global CLI tools (including `fastfetch`), and dev toolchains.
- [`nixos/dev.nix`](nixos/dev.nix) — Global development toolchains (C/C++, Rust, Node.js, Java) imported by `nixos/common.nix`.

## Home Manager modules (`home/`)

- [`home/common.nix`](home/common.nix) — Shared user defaults: Git identity, Neovim, global CLI utilities, XDG directories, and global Kitty binary (without attaching Awesome Legacy's `kitty.conf`).

Host-specific configuration stays in [`nix/hosts/`](../hosts/README.md), and profile-specific desktop configuration lives in [`ricing/`](../../ricing/README.md).
