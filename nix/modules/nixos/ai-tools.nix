# AI coding agents (T3 Code + Google Antigravity CLI) via numtide/llm-agents.nix.
# Kept in an isolated module so removing this import removes both the packages
# and the Numtide binary cache configuration.
{ inputs, pkgs, ... }:

let
  llmPackages = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  nix.settings = {
    extra-substituters = [ "https://cache.numtide.com" ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };

  # Enables dynamic-linker compatibility for proprietary/runtime-downloaded agent binaries.
  programs.nix-ld.enable = true;

  environment.systemPackages = [
    llmPackages.antigravity-cli
    llmPackages.t3code
    llmPackages.t3code-desktop
  ];
}
