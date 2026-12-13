# MacBook Air (`macbook`)

`aarch64-darwin` Apple Silicon host managed via [`nix-darwin`](https://github.com/nix-darwin/nix-darwin) (`darwinConfigurations.macbook`) and Home Manager.

## Modules

- [`configuration.nix`](configuration.nix) — Host identity (`MacBook-Air-de-SeraphyBR`), primary user (`seraphybr`), and `system.stateVersion = 6`
- [`defaults.nix`](defaults.nix) — Opt-in macOS `system.defaults` overrides
- [`homebrew.nix`](homebrew.nix) — Declarative Homebrew taps, formulae, and GUI casks (`onActivation.cleanup = "none"`)
- [`home.nix`](home.nix) — Imports [`../../modules/home/common.nix`](../../modules/home/common.nix), macOS CLI tools, shared Kitty/Zed/T3 Code themes, AeroSpace, Kitty, Zsh, LazyVim, and writable Zed settings seeding
- `home/` — Host-specific dotfiles (`.aerospace.toml`, `.p10k.zsh`, `.zprofile`, `.zshenv`, `.zshrc`, `.config/kitty/`, `.config/nvim/`)

## Usage

```sh
# Dry-run evaluation and build without modifying the system
nix build .#darwinConfigurations.macbook.system

# First-time adoption of existing .app bundles in /Applications before switch
brew install --cask --adopt antigravity chatgpt deezer discord firefox \
  google-chrome jetbrains-toolbox lm-studio microsoft-edge steam t3-code \
  telegram unsloth visual-studio-code zed

# Apply configuration
sudo darwin-rebuild switch --flake .#macbook
```

## Manual Reinstall Checklist

Apps intentionally outside `nix-darwin` / Homebrew:

- **Mac App Store:** Xcode, Apple Developer, WhatsApp, Prime Video, Delta, GarageBand, iMovie, Pages, Numbers, Keynote
- **Standalone installers:** VMware Fusion (Broadcom portal), IRPF (Receita Federal)
- **Launcher-managed games:** Hearthstone, World of Warcraft, Honkai Impact 3rd
