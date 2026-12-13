# macOS Nix Integration Plan (`nix-darwin` + Home Manager)

Architecture blueprint for adding the Apple Silicon MacBook Air (`aarch64-darwin`, user `seraphybr`) to this flake repository (based on `main`) using **`nix-darwin` (`nix-darwin-26.11`) + Home Manager**, while preserving existing NixOS boundaries (`flake.nix`, `nix/hosts/`, `nix/modules/`, `home/`, `ricing/`).

## 1. Architecture Summary

- **Flake output:** `darwinConfigurations.macbook` via a `mkDarwinHost` helper in `flake.nix` (mirroring `mkHost` for NixOS hosts `vmware` and `y530`).
- **New flake input:** `nix-darwin` pinned to `github:nix-darwin/nix-darwin/nix-darwin-26.11` with `inputs.nixpkgs.follows = "nixpkgs"`, staying aligned with the repository's `26.11` release family.
- **Activation command:** `sudo darwin-rebuild switch --flake ~/Git/dotfiles#macbook`.
- **Package split:**
  - **Nixpkgs (via Home Manager):** portable CLI tools, Git (+ declarative `gh` credential helper), Neovim, Ranger, Fastfetch, FFmpeg.
  - **Homebrew (declaratively orchestrated by `nix-darwin` `homebrew.*`):** macOS GUI apps (`.app` casks, adopting existing `/Applications` copies once with `brew install --cask --adopt`), fonts, and `cava`/`opencode`.
  - **Manual reinstall checklist:** Mac App Store apps (installed directly from the App Store; `masApps` intentionally not used) plus the 2 non-Brew, non-App-Store installers (`VMware Fusion`, `IRPF2026`).
- **Removed unused taps/packages:** `rtk-ai/tap` (`rtk`) and `playcover/playcover` (`playcover-community`) are excluded.

> **Channel note:** `flake.nix` pins `nixos-26.11` and `home-manager` `release-26.11`. Both evaluate on `aarch64-darwin`, though `nixos-*` gates CI on Linux rather than Darwin (`nixpkgs-26.11-darwin`). For portable CLI packages and dotfiles this usually hits `cache.nixos.org` directly; a separate Darwin `nixpkgs` input is only needed if a Darwin-specific derivation fails to build.

---

## 2. How `nix-darwin` Configures macOS (Official vs. Unofficial Mechanisms)

Every system-level module in `nix-darwin` is **opt-in**: if an option (such as `system.defaults.dock`) is not declared, `nix-darwin` does not touch that macOS preference.

| Feature | Underlying macOS mechanism | Status / safety |
| --- | --- | --- |
| **Touch ID for `sudo`** (`security.pam.services.sudo_local.touchIdAuth = true`) | Writes `/etc/pam.d/sudo_local` (`auth sufficient pam_tid.so`) | **Official Apple mechanism** (introduced in macOS Sonoma specifically so Touch ID `sudo` survives OS updates) |
| **Homebrew** (`homebrew.*`) | Generates a `Brewfile` and runs `brew bundle` during `darwin-rebuild switch` | **Official Homebrew workflow** — uses standard Homebrew; does not patch or replace `/opt/homebrew` |
| **User & system daemons** (`launchd.agents`, `launchd.daemons`) | Writes standard `.plist` files to `~/Library/LaunchAgents` or `/Library/LaunchDaemons` and loads via `launchctl` | **Official Apple mechanism** |
| **Fonts** (`fonts.packages`) | Links fonts into `/Library/Fonts/Nix Fonts` | **Official Apple directory** |
| **macOS preferences** (`system.defaults.*`) | Runs `defaults write` against standard macOS preference domains (`com.apple.dock`, `com.apple.finder`, `NSGlobalDomain`, etc.) | **Mixed (mostly official / semi-official):** uses Apple's native `defaults` / `cfprefsd` system (same backend as System Settings), though some hidden/undocumented keys can change or stop working across major macOS versions; always reversible |
| **Shell init & `/etc` management** (`/etc/zshrc`, `/etc/zprofile`, `/etc/nix/nix.conf`, `/run/current-system`) | Symlinks managed files through `/etc/static/...` (SIP-safe; outside the Sealed System Volume) | **Non-standard macOS convention (NixOS-style):** safe under SIP, but major macOS upgrades can overwrite `/etc/zshrc` or `/etc/zprofile`, requiring `darwin-rebuild switch` to re-apply hooks |

---

## 3. Target Directory Tree

Legend:
- `[unchanged]` — untouched by macOS support
- `[updated]` — cross-platform refactor or asset sync
- `[new]` — added for `macbook` (`nix-darwin` + Home Manager)

```text
dotfiles/
├── flake.nix                                   [updated]   Add nix-darwin input & mkDarwinHost -> darwinConfigurations.macbook
├── flake.lock                                  [updated]   Add nix-darwin-26.11 lock entry
├── README.md                                   [updated]   Document macbook target and darwin-rebuild commands
├── docs/
│   ├── architecture.md                         [updated]   Add darwinConfigurations.macbook and Darwin boundaries
│   └── macos-nix-plan.md                       [new]       This architecture plan
├── home/
│   ├── .config/
│   │   ├── kitty/themes/oceanbox.conf          [unchanged] Shared Kitty OceanBox theme (reusable on macOS)
│   │   ├── noctalia/palettes/OceanBox.json     [unchanged] Linux Noctalia palette
│   │   └── zed/
│   │       ├── settings.json                   [updated]   Sync latest shared Zed settings (material-icon-theme, fonts, vim)
│   │       └── themes/seraphybrs-themes.json   [unchanged] Shared ForestBox & OceanBox Zed themes
│   ├── .t3/themes/                             [unchanged] Shared ForestBox & OceanBox T3 Code themes (reusable on macOS)
│   └── wallpapers/                             [unchanged] Shared wallpapers
├── nix/
│   ├── overlays/                               [unchanged] Linux/NixOS overlays (awesome-pinned, vimix-gtk-themes, wlroots-vmwgfx)
│   ├── modules/
│   │   ├── README.md                           [updated]   Document darwin/ and cross-platform home/common.nix
│   │   ├── nixos/                              [unchanged] common.nix, dev.nix, ai-tools.nix (Linux/NixOS only)
│   │   ├── darwin/                             [new]
│   │   │   └── common.nix                      [new]       Shared macOS system defaults (allowUnfree, Touch ID sudo, nix daemon policy)
│   │   └── home/
│   │       └── common.nix                      [updated]   Cross-platform homeDirectory, Linux-gated xdg.userDirs & kitty
│   └── hosts/
│       ├── README.md                           [updated]   Add macbook row to host matrix
│       ├── vmware/                             [unchanged] aarch64-linux NixOS host (noctalia-umbriel default)
│       ├── y530/                               [unchanged] x86_64-linux NixOS host (awesome-legacy default)
│       └── macbook/                            [new]
│           ├── README.md                       [new]       Host summary, manual reinstall list, and activation commands
│           ├── configuration.nix               [new]       nix-darwin entrypoint (imports modules/darwin/common.nix, defaults, homebrew)
│           ├── defaults.nix                    [new]       Opt-in macOS system.defaults (kept minimal; only desired overrides)
│           ├── homebrew.nix                    [new]       Declarative taps, brews, and casks
│           ├── home.nix                        [new]       macOS Home Manager entrypoint (imports modules/home/common.nix)
│           └── home/                           [new]       macOS-specific dotfiles
│               ├── .aerospace.toml             [new]       AeroSpace tiling WM config
│               ├── .p10k.zsh                   [new]       Powerlevel10k prompt config
│               ├── .zprofile                   [new]       macOS path_helper, brew shellenv, local PATHs
│               ├── .zshrc                      [new]       macOS Zsh config
│               └── .config/
│                   ├── kitty/
│                   │   ├── kitty.conf          [new]       Kitty config (macOS font family + shared theme include)
│                   │   └── macos-lauch-services-cmdline [new] --single-instance
│                   └── nvim/                   [new]       LazyVim Lua config (distinct from awesome-legacy init.vim)
└── ricing/                                     [unchanged] Linux/NixOS profiles (awesome-legacy, gnome-default, noctalia-umbriel)
```

---

## 4. What Stays Identical vs. What Adapts

### Unchanged Repository Invariants
- **`ricing/` stays Linux-only.** `awesome-legacy`, `gnome-default`, and `noctalia-umbriel` are wired exclusively inside `mkHost` (`nixosConfigurations`).
- **`nix/hosts/vmware/` and `nix/hosts/y530/` stay untouched.**
- **`nix/modules/nixos/ai-tools.nix` (`llm-agents`) stays Linux-only.** On macOS, `antigravity` and `t3-code` are available as native auto-updating Homebrew Casks.
- **Submodules (`self.submodules = true`) and `nix/overlays/` stay untouched.**

### Shared Across Linux & macOS

#### 1. `nix/modules/home/common.nix`
Minimal cross-platform refactor preserving all existing Linux behavior (including the localized `xdg.userDirs` and declarative `gh` Git credential helper from `main`):

```nix
# Shared Home Manager configuration imported by all hosts (Linux and macOS).
{ config, lib, pkgs, ... }:

{
  home.username = "seraphybr";
  home.homeDirectory = lib.mkDefault (
    if pkgs.stdenv.hostPlatform.isDarwin then "/Users/seraphybr" else "/home/seraphybr"
  );

  programs.home-manager.enable = true;

  xdg.enable = true;
  xdg.userDirs = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    createDirectories = true;
    setSessionVariables = false;
    desktop = "${config.home.homeDirectory}/Área de trabalho";
    documents = "${config.home.homeDirectory}/Documentos";
    download = "${config.home.homeDirectory}/Downloads";
    music = "${config.home.homeDirectory}/Músicas";
    pictures = "${config.home.homeDirectory}/Imagens";
    publicShare = "${config.home.homeDirectory}/Público";
    templates = "${config.home.homeDirectory}/Modelos";
    videos = "${config.home.homeDirectory}/Vídeos";
  };

  home.sessionVariables = {
    TERMINAL = "kitty";
    EDITOR = "nvim";
  };

  home.packages =
    with pkgs;
    [
      bat
      curl
      eza
      fd
      gh
      git
      htop
      jq
      ripgrep
      wget
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      # On macOS, Kitty is installed as a native Homebrew Cask (.app).
      kitty
    ];

  home.shellAliases = {
    ll = "eza -lah";
    ls = "eza";
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "SeraphyBR";
        email = "luisjuniorbr@gmail.com";
      };
      credential = {
        "https://github.com".helper = [
          ""
          "!${pkgs.gh}/bin/gh auth git-credential"
        ];
        "https://gist.github.com".helper = [
          ""
          "!${pkgs.gh}/bin/gh auth git-credential"
        ];
      };
    };
  };
}
```

#### 2. Shared Theme Assets in `home/`
Already present on `main` and directly reusable on macOS via `nix/hosts/macbook/home.nix`:
- `home/.config/zed/themes` -> `~/.config/zed/themes` (ForestBox & OceanBox)
- `home/.config/kitty/themes` -> `~/.config/kitty/themes` (OceanBox)
- `home/.t3/themes/{forestbox,oceanbox}.json` -> `~/.t3/userdata/themes/`
- `home/wallpapers` (optional)

#### 3. Writable App Config Pattern (Zed & LazyVim)
- **Zed (`seedZedSettings` activation):** follows the exact pattern already used in `ricing/noctalia-umbriel/home.nix` — copies `home/.config/zed/settings.json` into `~/.config/zed/settings.json` only when absent or a symlink, keeping the file writable for live Zed UI edits while themes (`home/.config/zed/themes`) remain read-only Nix symlinks.
- **LazyVim (`mkOutOfStoreSymlink`):** links `~/.config/nvim` directly to `~/Git/dotfiles/nix/hosts/macbook/home/.config/nvim` so Lazy.nvim can update `lazy-lock.json` cleanly in Git.

---

## 5. Ownership Matrix (Local macOS Audit -> Target Owner)

### Dotfiles & User Configurations

| Local path on macOS | Target location in repo | Link strategy | Notes |
| --- | --- | --- | --- |
| `~/.gitconfig` | `nix/modules/home/common.nix` | Managed (`programs.git`) | Exact match + declarative `gh` credential helper |
| `~/.aerospace.toml` | `nix/hosts/macbook/home/.aerospace.toml` | Read-only Nix symlink (`home.file`) | Static WM config |
| `~/.config/zed/themes/` | `home/.config/zed/themes` | Read-only Nix symlink (`xdg.configFile`) | Shared with Linux hosts |
| `~/.config/zed/settings.json` | `home/.config/zed/settings.json` | Seed activation (`seedZedSettings`) | Matches `noctalia-umbriel`; seeds writable copy when absent |
| `~/.t3/userdata/themes/` | `home/.t3/themes/` | Read-only Nix symlink (`home.file`) | Shared ForestBox & OceanBox themes |
| `~/.config/kitty/` | `nix/hosts/macbook/home/.config/kitty/` + `home/.config/kitty/themes` | Read-only Nix symlink | `kitty.conf` (`FiraCode Nerd Font Mono`) + `macos-lauch-services-cmdline` |
| `~/.config/nvim/` | `nix/hosts/macbook/home/.config/nvim` | `mkOutOfStoreSymlink` | LazyVim (Lua); writable for `lazy-lock.json`; separate from `awesome-legacy` `init.vim` |
| `~/.p10k.zsh`, `~/.zshrc`, `~/.zprofile`, `~/.zshenv` | `nix/hosts/macbook/home/` | Read-only Nix symlink (or `programs.zsh`) | Preserves `path_helper`, `brew shellenv`, JetBrains Toolbox, `.local/bin`, `.lmstudio/bin`, `.cargo/env`, `vite-plus` |
| `~/.config/cava/config` | Unmanaged (local) | Keep local | Tied to Homebrew `cava` + `portaudio` |

### Packages: Nixpkgs vs. Homebrew Casks vs. App Store vs. Manual

#### A. Managed by Nixpkgs (Home Manager)
- **Shared (`nix/modules/home/common.nix`):** `bat`, `curl`, `eza`, `fd`, `gh`, `git`, `htop`, `jq`, `ripgrep`, `wget`.
- **macOS host (`nix/hosts/macbook/home.nix`):** `fastfetch`, `ffmpeg`, `neovim`, `ranger` (and optionally `tesseract` after verifying language packs on Darwin).

#### B. Managed by Homebrew Formulae & Taps (`homebrew.taps` / `homebrew.brews`)
- **Taps:** `nikitabobko/tap` (`rtk-ai/tap` and `playcover/playcover` dropped).
- **Formulae:** `cava`, `opencode` (build helpers `automake`/`gcc`/`libtool`/`pkgconf` and `python@3.14` kept only if still needed locally).

#### C. Managed by Homebrew Casks (`homebrew.casks`) — Verified Against Local Brew Catalog
Almost every GUI app currently in `/Applications` exists as an official Homebrew Cask, and nearly all declare `auto_updates = true` (meaning Homebrew installs them on a fresh machine without fighting their built-in auto-updaters):

- **Core workflow & fonts (already installed via Brew):**
  `aerospace`, `kitty`, `copilot-cli`, `opencode-desktop`, `podman-desktop`, `font-fira-code`, `font-fira-code-nerd-font`, `font-fira-sans`
- **Dev & AI apps (verified available in Homebrew Casks, `auto_updates = true`):**
  `zed`, `visual-studio-code`, `jetbrains-toolbox`, `antigravity`, `t3-code`, `lm-studio`, `unsloth`, `chatgpt`, `utm`
- **Browsers, networking & utilities (verified available in Homebrew Casks):**
  `firefox`, `google-chrome`, `microsoft-edge`, `tailscale-app`, `google-drive`, `logi-options+`
- **Communication, media & gaming launchers (verified available in Homebrew Casks):**
  `discord`, `telegram`, `whatsapp`, `microsoft-teams`, `deezer`, `steam`, `battle-net`, `sony-ps-remote-play`

> **One-time adoption step for existing `/Applications` apps:** Because apps outside the original 8 Brew casks were installed manually via DMG, run `brew install --cask --adopt <casks...>` once before the first `darwin-rebuild switch`. Homebrew registers the existing `.app` bundles without overwriting app data or re-downloading settings.

#### D. Manual Installs (Not Managed by `nix-darwin` — Documented in `nix/hosts/macbook/README.md`)
- **Mac App Store (`masApps` intentionally omitted):** `Xcode`, `Apple Developer`, `Prime Video`, `Delta`, `GarageBand`, `iMovie`, `Pages`, `Numbers`, `Keynote`.
- **Standalone manual downloads:**
  1. **VMware Fusion** (removed from Homebrew Cask due to Broadcom account login wall).
  2. **IRPF2026** (Receita Federal installer).
*(Plus games downloaded inside their launchers: Hearthstone, World of Warcraft, Honkai Impact 3rd.)*

#### E. Explicitly Excluded from Nix Management
- **Self-managed language & AI runtimes:** Xcode/Swift toolchains, Android Studio/Gradle, `~/.rustup` & `~/.cargo`, `vite-plus`, Ollama / LM Studio models.
- **Stateful / credential directories:** `~/.ssh`, `~/.config/gh`, `~/.t3` (except read-only theme files), `~/.codex`, `~/.cursor`, `~/.vscode`, `~/.antigravitycli`, `~/.gemini`, `~/.copilot`, `~/.config/opencode`, `~/.zsh_history`.

---

## 6. Flake & Module Sketches

### `flake.nix` Additions

```nix
# Inside inputs:
nix-darwin = {
  url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

```nix
# Inside outputs let-block (alongside mkHost):
mkDarwinHost = { system, hostConfig, homeConfig }:
  nix-darwin.lib.darwinSystem {
    specialArgs = { inherit inputs; };
    modules = [
      { nixpkgs.hostPlatform = system; }
      hostConfig
      home-manager.darwinModules.home-manager
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.backupFileExtension = "hm-backup";
        home-manager.extraSpecialArgs = { inherit inputs; };
        home-manager.users.seraphybr = import homeConfig;
      }
    ];
  };
```

```nix
# Inside outputs attrset (alongside nixosConfigurations):
darwinConfigurations = {
  macbook = mkDarwinHost {
    system = "aarch64-darwin";
    hostConfig = ./nix/hosts/macbook/configuration.nix;
    homeConfig = ./nix/hosts/macbook/home.nix;
  };
};
```

### `nix/modules/darwin/common.nix`

```nix
# Shared nix-darwin base imported by macOS hosts.
{ ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # Official macOS Sonoma+ PAM file (/etc/pam.d/sudo_local) for Touch ID sudo.
  security.pam.services.sudo_local.touchIdAuth = true;

  # Keep Zsh initialization compatible with nix-darwin environment hooks.
  programs.zsh.enable = true;
}
```

### `nix/hosts/macbook/configuration.nix`

```nix
# nix-darwin host configuration for the Apple Silicon MacBook Air.
{ ... }:

{
  imports = [
    ../../modules/darwin/common.nix
    ./defaults.nix
    ./homebrew.nix
  ];

  networking.hostName = "MacBook-Air-de-SeraphyBR";
  system.primaryUser = "seraphybr";

  users.users.seraphybr = {
    name = "seraphybr";
    home = "/Users/seraphybr";
  };

  # Used for nix-darwin backwards compatibility (never change after initial install).
  system.stateVersion = 6;
}
```

### `nix/hosts/macbook/defaults.nix`

```nix
# Opt-in macOS preferences (system.defaults).
# Leave unset anything you prefer to manage manually in System Settings.
{ ... }:

{
  system.defaults = {
    # Examples (uncomment only what you actually want declarative):
    # finder.AppleShowAllExtensions = true;
    # finder.ShowPathbar = true;
    # dock.autohide = true;
    # NSGlobalDomain.ApplePressAndHoldEnabled = false;
  };
}
```

### `nix/hosts/macbook/homebrew.nix`

```nix
# Declarative Homebrew layer managed by nix-darwin (coexists with manual installs).
{ ... }:

{
  homebrew = {
    enable = true;

    # Safe coexistence: never uninstall manually added apps or fight auto-updaters.
    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };

    taps = [
      "nikitabobko/tap"
    ];

    brews = [
      "cava"
      "opencode"
    ];

    casks = [
      # Core workflow & fonts (already installed via Homebrew)
      "aerospace"
      "copilot-cli"
      "font-fira-code"
      "font-fira-code-nerd-font"
      "font-fira-sans"
      "kitty"
      "opencode-desktop"
      "podman-desktop"

      # Adopted GUI apps (run `brew install --cask --adopt <cask>` once on
      # this Mac before first darwin-rebuild switch; auto-installs on reinstall)
      "antigravity"
      "battle-net"
      "chatgpt"
      "deezer"
      "discord"
      "firefox"
      "google-chrome"
      "google-drive"
      "jetbrains-toolbox"
      "lm-studio"
      "logi-options+"
      "microsoft-edge"
      "microsoft-teams"
      "sony-ps-remote-play"
      "steam"
      "t3-code"
      "tailscale-app"
      "telegram"
      "unsloth"
      "utm"
      "visual-studio-code"
      "whatsapp"
      "zed"
    ];
  };
}
```

### `nix/hosts/macbook/home.nix`

```nix
# Home Manager configuration for the Apple Silicon MacBook Air.
{ config, lib, pkgs, ... }:

let
  dotfilesDir = "${config.home.homeDirectory}/Git/dotfiles";
  linkMutable = path: config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/${path}";
in
{
  imports = [ ../../modules/home/common.nix ];

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    fastfetch
    ffmpeg
    neovim
    ranger
  ];

  home.shellAliases = {
    rebuild = "sudo darwin-rebuild switch --flake ~/Git/dotfiles#macbook";
    update = "nix flake update --flake ~/Git/dotfiles";
  };

  home.file = {
    ".aerospace.toml".source = ./home/.aerospace.toml;
    ".p10k.zsh".source = ./home/.p10k.zsh;
    ".zprofile".source = ./home/.zprofile;
    ".zshrc".source = ./home/.zshrc;

    # Reuse shared custom T3 Code themes from home/.t3/themes/.
    ".t3/userdata/themes/forestbox.json".source = ../../../home/.t3/themes/forestbox.json;
    ".t3/userdata/themes/oceanbox.json".source = ../../../home/.t3/themes/oceanbox.json;
  };

  xdg.configFile = {
    "kitty/kitty.conf".source = ./home/.config/kitty/kitty.conf;
    "kitty/macos-lauch-services-cmdline".source = ./home/.config/kitty/macos-lauch-services-cmdline;
    "kitty/themes".source = ../../../home/.config/kitty/themes;
    "zed/themes".source = ../../../home/.config/zed/themes;

    # Keep LazyVim writable for lazy-lock.json updates.
    "nvim".source = linkMutable "nix/hosts/macbook/home/.config/nvim";
  };

  # Seed writable Zed settings when absent (matches ricing/noctalia-umbriel/home.nix).
  home.activation.seedZedSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/.config/zed"
    if [ -L "$HOME/.config/zed/settings.json" ] || [ ! -e "$HOME/.config/zed/settings.json" ]; then
      rm -f "$HOME/.config/zed/settings.json"
      install -m 644 ${../../../home/.config/zed/settings.json} "$HOME/.config/zed/settings.json"
    fi
  '';
}
```

---

## 7. Execution, Validation & Rollback Sequence

### Phase 0 — Prerequisites (Before Installing Nix)
1. Back up local dotfiles and take a `Brewfile` snapshot (`brew bundle dump --describe`).
2. Adopt existing `/Applications` apps into Homebrew (`brew install --cask --adopt <casks...>`) so `homebrew.casks` activates without "App already exists" conflicts.
3. Install Nix on macOS (required once before `nix-darwin` can run, since macOS does not ship with Nix):
   - **Determinate Nix Installer** (easiest to uninstall cleanly via `/nix/nix-installer uninstall`, enables Flakes by default, resilient to macOS upgrades; set `nix.enable = false;` in `nix/modules/darwin/common.nix` so `nix-darwin` does not conflict with Determinate's managed daemon).
   - **Official Nix installer (`nixos.org`)** (upstream Nix managed directly by `nix-darwin` with `nix.enable = true;` and `nix.settings.experimental-features = [ "nix-command" "flakes" ];`; requires manual steps if uninstalling `/nix` later).

### Phase 1 — Cross-Platform Repo Prep
1. Update `nix/modules/home/common.nix` with `isDarwin` / `isLinux` guards.
2. Add `nix-darwin-26.11` input and `mkDarwinHost` to `flake.nix`, plus `nix/modules/darwin/common.nix` and `nix/hosts/macbook/`.
3. Validate that existing NixOS hosts (`vmware`, `y530`, and their specialisations) still evaluate cleanly via read-only `ssh nixos` `nix eval`.

### Phase 2 — Dry-Run & First Activation on macOS
1. Stage all new files (`git add`) so the Git-based flake can evaluate them.
2. **Dry-run build first (zero system or `~` changes):**
   ```sh
   nix build .#darwinConfigurations.macbook.system
   ```
3. Inspect `result/` to verify generated `/etc`, `Brewfile`, and Home Manager links.
4. **First activation** (existing dotfiles are backed up with `.hm-backup`):
   ```sh
   sudo nix run nix-darwin/nix-darwin-26.11 -- switch --flake ~/Git/dotfiles#macbook
   ```
5. Verify PATH order (`/etc/profiles/per-user/seraphybr/bin` + `/opt/homebrew/bin`), Touch ID `sudo`, AeroSpace Accessibility permissions, Zed saving UI settings, and LazyVim opening cleanly.
6. Optionally remove duplicate CLI Homebrew formulae (`gh`, `git`, `htop`, `neovim`, `ranger`, `fastfetch`, `ffmpeg`) once verified from Nixpkgs.

### Rollback
- **System rollback:** `sudo darwin-rebuild --rollback` restores the previous macOS generation.
- **Dotfile restore:** restore any `.hm-backup` files created by Home Manager.
- **Full uninstall:** Determinate Nix provides `/nix/nix-installer uninstall` (after `darwin-uninstaller` if needed), reverting `/nix` cleanly without touching Homebrew or `/Applications`.
