# Declarative Homebrew layer managed by nix-darwin.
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

      # Adopted .app GUI casks (adopted via `brew install --cask --adopt`)
      "antigravity"
      "chatgpt"
      "deezer"
      "discord"
      "firefox"
      "google-chrome"
      "jetbrains-toolbox"
      "lm-studio"
      "microsoft-edge"
      "steam"
      "t3-code"
      "telegram"
      "unsloth"
      "visual-studio-code"
      "zed"

      # Pending adoption (installed UTM 5.0.8 vs Brew 5.0.9; update UTM or run
      # `brew install --cask --force utm`, then uncomment):
      # "utm"

      # .pkg / script installer casks (Homebrew cannot `--adopt` these without
      # re-running their installers; uncomment on a fresh macOS install):
      # "battle-net"
      # "google-drive"
      # "logi-options+"
      # "microsoft-teams"
      # "sony-ps-remote-play"
      # "tailscale-app"
    ];
  };
}
