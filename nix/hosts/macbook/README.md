# MacBook Air (`macbook`)

![macOS logo](../../../docs/assets/logos/apple-macos.svg)

macOS host configuration exposed as `darwinConfigurations.macbook`, managed via [`nix-darwin`](https://github.com/nix-darwin/nix-darwin) and Home Manager alongside declarative Homebrew casks.

## Hardware specifications

| Item | Value |
| --- | --- |
| Model | Apple MacBook Air (`Mac17,3`, `MDHG4BZ/A`) |
| Architecture | `aarch64-darwin` |
| SoC / CPU | Apple M5 — 10 cores (4 Super + 6 Efficiency) |
| GPU | Apple M5 integrated 10-core GPU |
| Memory | 24 GB unified memory |
| Display | Built-in Liquid Retina (`2560×1664`) |
| Storage | 1 TB APFS SSD (`/` + encrypted `/nix` APFS volume) |
| OS | macOS `27.2.1` (`26B131`) |
| `system.stateVersion` | `6` (`nix-darwin-26.11`) |
| `home.stateVersion` | `26.11` |
| Hostname | `MacBook-Air-de-SeraphyBR` |
| Window manager | AeroSpace (`~/.aerospace.toml`) |

## Configuration layout

- [`configuration.nix`](configuration.nix) — Host entrypoint composing [`darwin/common.nix`](../../modules/darwin/common.nix), [`defaults.nix`](defaults.nix), and [`homebrew.nix`](homebrew.nix), setting hostname, `system.primaryUser`, and `system.stateVersion = 6`.
- [`defaults.nix`](defaults.nix) — Opt-in macOS `system.defaults` overrides (kept empty unless explicit overrides are desired).
- [`homebrew.nix`](homebrew.nix) — Declarative Homebrew taps (`nikitabobko/tap`), formulae (`cava`, `opencode`), and GUI casks (`onActivation.cleanup = "none"` so manual installs coexist safely).
- [`home.nix`](home.nix) — Uses `home.stateVersion = "26.11"`, imports [`home/common.nix`](../../modules/home/common.nix), adds macOS CLI packages, links AeroSpace/Kitty/Zsh dotfiles and shared Kitty/Zed themes, installs T3 Code themes as regular files, and seeds writable Zed and LazyVim configs.
- `home/` — Host-specific dotfiles (`.aerospace.toml`, `.p10k.zsh`, `.zprofile`, `.zshenv`, `.zshrc`, `.config/kitty/`, `.config/nvim/`).

## Usage

[`nh`](https://github.com/nix-community/nh) is enabled globally via [`darwin/common.nix`](../../modules/darwin/common.nix) (`NH_FLAKE=/Users/seraphybr/Git/dotfiles`, `NH_ASK=1`).

```sh
# Preferred: apply configuration with nh (prompts after showing package diff)
nh darwin switch -H macbook

# First-time adoption of existing .app bundles in /Applications before switch
brew install --cask --adopt antigravity chatgpt deezer discord firefox \
  google-chrome jetbrains-toolbox lm-studio microsoft-edge steam t3-code \
  telegram unsloth visual-studio-code zed
```

Native equivalents (without `nh`):

```sh
# Dry-run evaluation and build without modifying the system
nix build .#darwinConfigurations.macbook.system

# Apply configuration
sudo darwin-rebuild switch --flake .#macbook
```

## Manual reinstall checklist

Apps intentionally outside `nix-darwin` / Homebrew:

- **Mac App Store:** Xcode, Apple Developer, WhatsApp, Prime Video, Delta, GarageBand, iMovie, Pages, Numbers, Keynote
- **Standalone installers:** VMware Fusion (Broadcom portal), IRPF (Receita Federal)
- **Launcher-managed games:** Hearthstone, World of Warcraft, Honkai Impact 3rd

---

macOS logo source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:MacOS_wordmark_(2017).svg).
