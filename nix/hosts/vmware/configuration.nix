# VMware guest host entrypoint (desktop ricing is composed in flake.nix).
{ ... }:

{
  imports = [
    ../../modules/nixos/common.nix
    # Fix vmwgfx SVGA3D DMA-BUF handle cleanup in wlroots_0_20 (see overlay comments).
    ../../overlays/wlroots-vmwgfx.nix
    ./users.nix
    ./hardware.nix
    ./network.nix
    ./boot.nix
    ./packages.nix
    ./services.nix
  ];

  system.stateVersion = "26.11";
}
