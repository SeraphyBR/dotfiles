# Ricing Profiles

Desktop profiles encapsulate display managers, window managers or desktop environments, profile packages, Home Manager dotfiles, helper scripts, and visual assets.

## Profiles

- [`gnome-default/`](gnome-default/README.md) — GNOME Shell + GDM desktop profile exposed as a recovery specialisation on [`vmware`](../nix/hosts/vmware/README.md).
- [`awesome-legacy/`](awesome-legacy/README.md) — Legacy X11 / AwesomeWM setup with profile-scoped dotfiles (`home/`), scripts (`scripts/`), and boot/greeter assets (`assets/`).
- [`noctalia-umbriel/`](noctalia-umbriel/README.md) — Native Wayland default desktop on [`vmware`](../nix/hosts/vmware/README.md) pairing Noctalia v5, Umbriel, Luciole, and Noctalia Greeter (`greetd`), with `OceanBox` Zed theme, Ranger-like Yazi, and Kitty/Zsh+Starship.

Global package availability (such as Zsh, Neovim, and Kitty) is decoupled from profile dotfile ownership: customized configs in `awesome-legacy/home/` are linked only when AwesomeWM is enabled.
