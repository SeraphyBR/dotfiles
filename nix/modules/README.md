# Nix modules

This directory holds NixOS and Home Manager modules that are shared across hosts and profiles.

- [`home/common-dotfiles.nix`](home/common-dotfiles.nix) keeps Kitty installed as a shared terminal application. Its customized configuration lives in the Awesome Legacy profile.

Host-specific behavior stays in `../hosts/`; desktop settings and packages stay in `../../ricing/`. Move a setting here only when at least two current configurations intentionally share it.
