# GNOME Default

Standard GNOME Shell desktop profile used as the base desktop on the [`vmware`](../../nix/hosts/vmware/README.md) host.

## Modules

- [`system.nix`](system.nix) — Enables GDM (`services.displayManager.gdm.enable`) and GNOME Shell (`services.desktopManager.gnome.enable`).
- [`programs.nix`](programs.nix) — Enables `dconf` (`programs.dconf.enable`) and Firefox (`programs.firefox.enable`).

## Scope

Qutebrowser and all Awesome Legacy dotfiles (`.zshrc`, `kitty.conf`, `nvim`, `ranger`, etc.) are excluded from this profile. Shared applications like Kitty (provided by [`common-dotfiles.nix`](../../nix/modules/home/common-dotfiles.nix)), Neovim, and Zsh remain available with default configs.
