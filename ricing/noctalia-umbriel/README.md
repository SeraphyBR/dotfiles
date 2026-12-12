# Noctalia + Umbriel

Modern native Wayland desktop profile pairing **Noctalia v5**, **Umbriel**, **Luciole**, and **Noctalia Greeter** with a unified ocean-blue visual identity (`OceanBox`).

## Screenshots:

![Noctalia + Umbriel](../../docs/assets/screenshots/noctalia-umbriel.png)

## Setup Description:

The Nix modules for this profile are [`system.nix`](system.nix), [`programs.nix`](programs.nix), and [`home.nix`](home.nix). Profile configs live in [`home/`](home/), while shared wallpapers and Zed themes (`OceanBox` and `ForestBox`) are linked from [`home/`](../../home/).

| Type              | Program                                                                                                          |
| :---------------- | :--------------------------------------------------------------------------------------------------------------- |
| Linux Distro      | [NixOS](https://nixos.org/)                                                                                      |
| Display Manager   | [Noctalia Greeter](https://docs.noctalia.dev/) ([greetd](https://sr.ht/~kennylevinsen/greetd/))                  |
| Wayland Compositor | [Umbriel](https://github.com/noctalia-dev/umbriel) (`wlroots 0.20` + `umbrielfx`)                               |
| Desktop Shell     | [Noctalia v5](https://noctalia.dev/) (bar, control center, launcher, notifications, OSD, lock screen, theming)   |
| Web Browser       | [Google Chrome](https://www.google.com/chrome/) (native Wayland via `NIXOS_OZONE_WL=1`)                          |
| Video Player      | [MPV](https://mpv.io/)                                                                                           |
| File Manager      | [Luciole](https://github.com/noctalia-dev/luciole) (GUI) / [Yazi](https://yazi-rs.github.io/) (TUI, Ranger-like) |
| Image Viewer      | [imv](https://sr.ht/~exec64/imv/) / [Kitty](https://sw.kovidgoyal.net/kitty/) (native image preview in Yazi)     |
| PDF Viewer        | [Zathura](https://pwmt.org/projects/zathura/)                                                                    |
| Screenshot Tool   | [grim](https://sr.ht/~emersion/grim/) + [slurp](https://github.com/emersion/slurp) + [satty](https://github.com/gabm/Satty) |
| Clipboard / Night | [wl-clipboard](https://github.com/bugaevc/wl-clipboard) + [cliphist](https://github.com/sentriz/cliphist) + [wlsunset](https://sr.ht/~kennylevinsen/wlsunset/) |
| Terminal Emulator | [Kitty](https://sw.kovidgoyal.net/kitty/) (`OceanBox` theme)                                                     |
| Shell             | [Zsh](https://www.zsh.org/) + [Starship](https://starship.rs/)                                                   |
| Text Editor       | [Zed](https://zed.dev/) (`OceanBox` theme) / [Neovim](https://neovim.io/)                                        |
| AI Agents         | [T3 Code](https://github.com/pingdotgg/t3code) (`t3code` + `t3code-desktop`) + [Antigravity CLI (`agy`)](https://antigravity.google/) via [`ai-tools.nix`](../../nix/modules/nixos/ai-tools.nix) |
| System Monitor    | [btop](https://github.com/aristocratos/btop)                                                                     |
| Fonts             | [Fira Sans](https://github.com/mozilla/Fira) (UI) / [Fira Code](https://github.com/tonsky/FiraCode) + Nerd Font  |
| GTK Theme         | [adw-gtk3-dark](https://github.com/lassekongo83/adw-gtk3)                                                        |
| Cursor Theme      | [Bibata Modern Classic](https://github.com/ful1e5/Bibata_Cursor)                                                 |
| Icon Theme        | [Papirus Dark](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme)                                     |

### Notes

- **Unified `OceanBox` theming & editable GUI settings**: Noctalia v5 loads the custom `OceanBox` palette from [`home/.config/noctalia/palettes/OceanBox.json`](../../home/.config/noctalia/palettes/OceanBox.json) and syncs it automatically to Luciole (`~/.config/luciole/colors.toml`) and Umbriel (`~/.config/umbriel/noctalia.toml`) via built-in templates. Runtime Noctalia GUI changes persist in `~/.local/state/noctalia/settings.toml`, while Zed and T3 Code seed writable settings files on first activation and link shared custom themes from [`home/.config/zed/themes/`](../../home/.config/zed/themes/), [`home/.t3/themes/`](../../home/.t3/themes/), and [`home/.config/kitty/themes/`](../../home/.config/kitty/themes/).
- **Umbriel keybinds**: [`home/.config/umbriel/config.toml`](home/.config/umbriel/config.toml) defines explicit `[keybinds]` combining Umbriel/Noctalia defaults with AwesomeWM/AeroSpace ergonomics (`Mod` / `Mod+D` launcher, `Mod+Return` Kitty, `Mod+B` Chrome, `Mod+E` Zed, `Mod+Shift+F` Yazi, `Mod+Q` close, `Mod+HJKL` / arrows focus & move, `Mod+Minus`/`Mod+Equal` resize, `Mod+1..9` workspaces, `Mod+Tab` / `Mod+Escape` last workspace, `Mod+Slash` cheatsheet).
