# Nix Modules

Shared NixOS and Home Manager modules imported intentionally across multiple hosts or profiles.

- [`home/common-dotfiles.nix`](home/common-dotfiles.nix) — Installs Kitty across desktop profiles without attaching Awesome Legacy's `kitty.conf`.

Host-specific configuration stays in [`nix/hosts/`](../hosts/README.md), and profile-specific desktop configuration lives in [`ricing/`](../../ricing/README.md).
