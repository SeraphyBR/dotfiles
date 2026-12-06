# Ricing Profiles

Desktop profiles encapsulate display managers, window managers or desktop environments, profile packages, Home Manager dotfiles, helper scripts, and visual assets.

## Profiles

- [`gnome-default/`](gnome-default/README.md) — GNOME Shell + GDM base desktop used by [`vmware`](../nix/hosts/vmware/README.md).
- [`awesome-legacy/`](awesome-legacy/README.md) — Legacy X11 / AwesomeWM setup with profile-scoped dotfiles (`home/`), scripts (`scripts/`), and boot/greeter assets (`assets/`).

Global package availability (such as Zsh, Neovim, and Kitty) is decoupled from profile dotfile ownership: customized configs in `awesome-legacy/home/` are linked only when AwesomeWM is enabled.
