# Awesome Legacy

![Dotfiles](../../docs/assets/logo.png)

My legacy X11 / AwesomeWM desktop profile, preserved as a self-contained ricing configuration for backup, sharing, and multi-host reuse.

-   [A post on my blog commenting on my dotfiles. (PT-BR) [Old Setup with Bspwm]](https://seraphybr.gitlab.io/DotFiles/)

## Screenshots:

![Screenshot-1](../../docs/assets/screenshots/1.png)

### Rofi:

![Screenshot-2](../../docs/assets/screenshots/2.png)

### GTK/QT Look:

![Screenshot-3](../../docs/assets/screenshots/3.png)

### VSCode Look:

![Screenshot-4](../../docs/assets/screenshots/4.png)

## Setup Description:

The Nix modules for this profile are [`system.nix`](system.nix), [`programs.nix`](programs.nix), and [`home.nix`](home.nix). Ordinary app configs, dotfiles, helper scripts, and assets live in [`home/`](home/), [`scripts/`](scripts/), and [`assets/`](assets/).

| Type              | Program                                                                                                                           |
| :---------------- | :-------------------------------------------------------------------------------------------------------------------------------- |
| Linux Distro      | [NixOS](https://nixos.org/Welcome)                                                                                                |
| Window Manager    | [Awesome](https://awesomewm.org/)                                                                                                 |
| Compositor        | [Picom](https://github.com/yshui/picom)                                                                                           |
| Web Browser       | [qutebrowser](https://qutebrowser.org/)                                                                                           |
| Program Launcher  | [Rofi](https://github.com/DaveDavenport/rofi)                                                                                     |
| Music Player      | [Ncmpcpp](https://rybczak.net/ncmpcpp/) + [Mpd](https://github.com/MusicPlayerDaemon/MPD)                                         |
| Vídeo Player      | [MPV](https://mpv.io/)                                                                                                            |
| Sound Visualizer  | [Cava](https://github.com/karlstav/cava)                                                                                          |
| File Manager      | [Ranger](https://github.com/ranger/ranger) with [Icons](https://github.com/alexanderjeurissen/ranger_devicons)                    |
| Image Viewer      | [Sxiv](https://github.com/muennich/sxiv) / [Kitty](https://sw.kovidgoyal.net/kitty/index.html) (native image preview in Ranger)   |
| PDF Viewer        | [zathura](https://github.com/pwmt/zathura)                                                                                        |
| Wallpaper Setter  | [hsetroot](https://github.com/himdel/hsetroot)                                                                                    |
| Screenshot tool   | [Shotgun](https://github.com/neXromancers/shotgun) + [Slop](https://github.com/naelstrof/slop)                                    |
| Terminal Emulator | [Kitty](https://sw.kovidgoyal.net/kitty/index.html)                                                                               |
| Shell             | Zsh ([Oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh) with [PowerLevel10k](https://github.com/romkatv/powerlevel10k) theme) |
| Text Editor       | [Neovim](https://neovim.io/) / [VScode](https://code.visualstudio.com/)                                                           |
| Lock Screen       | [Betterlockscreen](https://github.com/pavanjadhaw/betterlockscreen) (i3lock-color script)                                         |
| Automounter       | [Udiskie](https://github.com/coldfix/udiskie)                                                                                     |
| GTK theme         | [vimix-dark-compact-beryl](https://github.com/vinceliuice/vimix-gtk-themes)                                                       |
| Cursor theme      | [Bibata Oil](https://github.com/ful1e5/Bibata_Cursor)                                                                             |
| Icon theme        | [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/)                                                          |

##### Obs: My vscode settings are not present in this repository, they are saved in a private gist, if you are interested, talk to me on the telegram.
