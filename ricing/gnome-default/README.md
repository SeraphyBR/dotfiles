# GNOME Default

Standard GNOME Shell desktop profile kept as a clean recovery specialisation on [`vmware`](../../nix/hosts/vmware/README.md).

## Screenshots:

![GNOME Shell](https://commons.wikimedia.org/wiki/Special:FilePath/GNOME_Shell.png)

## Setup Description:

The Nix modules for this profile are [`system.nix`](system.nix) and [`programs.nix`](programs.nix). Legacy AwesomeWM and Noctalia dotfiles are excluded from this profile; shared CLI tools and terminals from [`nix/modules/home/common.nix`](../../nix/modules/home/common.nix) remain available with their defaults.

| Type                | Program                                                              |
| :------------------ | :------------------------------------------------------------------- |
| Linux Distro        | [NixOS](https://nixos.org/)                                          |
| Display Manager     | [GDM](https://gitlab.gnome.org/GNOME/gdm)                            |
| Desktop Environment | [GNOME Shell](https://www.gnome.org/)                                |
| Web Browser         | [Firefox](https://www.mozilla.org/firefox/)                          |
| Terminal Emulator   | [Kitty](https://sw.kovidgoyal.net/kitty/) / GNOME Console            |
| Shell               | [Zsh](https://www.zsh.org/)                                          |
| Text Editor         | [Neovim](https://neovim.io/)                                         |
| Settings Backend    | [dconf](https://wiki.gnome.org/Projects/dconf)                       |

---

GNOME Shell screenshot source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:GNOME_Shell.png).
