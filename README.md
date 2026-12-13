<p align="center">
  <img src="docs/assets/logo.png" alt="Dotfiles" />
</p>

<p align="center">
  Multi-host NixOS flake and desktop dotfiles repository.
</p>

## Desktop Profiles

Click any screenshot or title to open the profile's full gallery, package table, and configuration notes.

<p align="center">
  <a href="ricing/awesome-legacy/README.md">
    <img src="docs/assets/screenshots/1.png" alt="Awesome Legacy" width="100%" />
  </a>
  <br />
  <strong><a href="ricing/awesome-legacy/README.md">Awesome Legacy</a></strong> — Featured X11 profile (<code>AwesomeWM</code>, <code>Picom</code>, <code>Rofi</code>, <code>Ranger</code>, <code>ForestBox</code>) · default on <a href="nix/hosts/y530/README.md"><code>y530</code></a>
</p>

<table>
  <tr>
    <td align="center" width="50%">
      <a href="ricing/noctalia-umbriel/README.md">
        <img src="docs/assets/screenshots/noctalia-umbriel.png" alt="Noctalia + Umbriel" width="100%" />
      </a>
      <br />
      <strong><a href="ricing/noctalia-umbriel/README.md">Noctalia + Umbriel</a></strong> <em>(WIP)</em>
      <br />
      Native Wayland (<code>Noctalia v5</code>, <code>Umbriel</code>, <code>Luciole</code>, <code>OceanBox</code> Zed) · default on <a href="nix/hosts/vmware/README.md"><code>vmware</code></a>
    </td>
    <td align="center" width="50%">
      <a href="ricing/gnome-default/README.md">
        <img src="https://commons.wikimedia.org/wiki/Special:FilePath/GNOME_Shell.png" alt="GNOME Default" width="100%" />
      </a>
      <br />
      <strong><a href="ricing/gnome-default/README.md">GNOME Default</a></strong>
      <br />
      Stock <code>GNOME Shell</code> + <code>GDM</code> · recovery specialisation on <a href="nix/hosts/vmware/README.md"><code>vmware</code></a>
    </td>
  </tr>
</table>

## Structure

- [`ricing/`](ricing/README.md) — Self-contained desktop profiles, profile-scoped packages, dotfiles, scripts, and assets
- [`nix/hosts/`](nix/hosts/README.md) — Machine-specific NixOS (`nixosConfigurations.<host>`) and macOS (`darwinConfigurations.<host>`) configurations
  - [`nix/hosts/vmware/`](nix/hosts/vmware/README.md) — `aarch64-linux` VMware Fusion guest (`noctalia-umbriel` default + `gnome-default` and `awesome-legacy` specialisations)
  - [`nix/hosts/y530/`](nix/hosts/y530/README.md) — `x86_64-linux` Lenovo Legion Y530 (`awesome-legacy` default + `gamer-nvidia` specialisation)
  - [`nix/hosts/macbook/`](nix/hosts/macbook/README.md) — `aarch64-darwin` Apple Silicon MacBook Air (`nix-darwin` + Home Manager + declarative Homebrew)
- [`nix/modules/`](nix/modules/README.md) — Shared NixOS, Darwin, and Home Manager modules
- [`nix/overlays/`](nix/overlays/README.md) — Nixpkgs overlays and pinned overrides
- [`home/`](home/) — Shared user assets (wallpapers and Zed themes/settings)
- [`docs/`](docs/README.md) — Architecture notes and documentation assets

## Usage

### Requirements

- **NixOS** (`26.11` target) with `flakes` and `nix-command` enabled (`nix.settings.experimental-features = [ "nix-command" "flakes" ];`)
- **Git** (needed to fetch pinned submodules used by `awesome-legacy`)

### Clone & rebuild

```sh
# Clone with pinned Git submodules
git clone --recurse-submodules https://github.com/SeraphyBR/dotfiles.git
cd dotfiles

# Validate evaluation/build without modifying the running system
nixos-rebuild dry-build --flake .#vmware
nixos-rebuild dry-build --flake .#y530

# Install as the next boot generation (recommended when changing display managers)
sudo nixos-rebuild boot --flake .#<host>

# Apply immediately on the target host (optionally selecting a specialisation)
sudo nixos-rebuild switch --flake .#<host>
sudo nixos-rebuild switch --flake .#vmware --specialisation awesome-legacy

# macOS (nix-darwin): dry-run build and apply
nix build .#darwinConfigurations.macbook.system
sudo darwin-rebuild switch --flake .#macbook
```

See [Architecture](docs/architecture.md) for ownership boundaries, multi-architecture rules, and submodule maintenance.
