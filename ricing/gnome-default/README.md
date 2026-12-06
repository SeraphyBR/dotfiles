# GNOME Default

GNOME is the normal desktop for the VMware host. Keeping it in the base host configuration provides a working graphical session and a recovery path while Awesome Legacy is tested as a NixOS specialisation.

## Included

- GNOME Shell and GDM, declared in [`system.nix`](system.nix).
- Host level tools and the global Kitty terminal remain available.
- Firefox is currently enabled by the VMware host configuration.

Qutebrowser and the legacy Awesome dotfiles are kept out of this profile. Kitty remains installed for SSH and as an alternate terminal, while its customized `kitty.conf` belongs to Awesome Legacy.

The base GNOME configuration is not a specialisation. NixOS specialisations add bootable variants to a base system; leaving GNOME in the base means the regular boot entry remains a usable desktop if the Awesome variant has a problem.
