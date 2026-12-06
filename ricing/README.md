# Ricing profiles

Profiles own the desktop experience: window manager or desktop environment, profile packages, visual settings, scripts, assets, and the dotfiles those programs consume. Nix modules and normal configuration files are kept in separate locations inside each profile.

- [`gnome-default/`](gnome-default/README.md): VMware's normal GNOME desktop, with Firefox and the working graphical recovery path.
- [`awesome-legacy/`](awesome-legacy/README.md): the old X11/Awesome setup, including its own Zsh, Kitty, Neovim, Ranger, Qutebrowser, and other app configurations.

Global packages do not make their configuration global. For example, Kitty, Neovim, and Zsh can remain installed across profiles while their customized files are only linked by Awesome Legacy.
