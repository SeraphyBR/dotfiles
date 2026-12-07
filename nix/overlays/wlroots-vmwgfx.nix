# Patches wlroots_0_20 to fall back to DRM_VMW_UNREF_SURFACE when
# drmCloseBufferHandle fails with EINVAL on VMware vmwgfx TTM surface handles.
# Without this, GPU-accelerated (SVGA3D) Wayland clients such as noctalia-greeter
# and Noctalia under Umbriel crash with Wayland protocol error 7 (INVALID_WL_BUFFER).
#
# References:
# - https://github.com/hyprwm/aquamarine/issues/360
# - https://github.com/hyprwm/Hyprland/discussions/12966
# - https://aur.archlinux.org/packages/wlroots0.20-vmwgfx
{ ... }:

{
  nixpkgs.overlays = [
    (final: prev: {
      wlroots_0_20 = prev.wlroots_0_20.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ./wlroots-vmwgfx.patch ];
      });
    })
  ];
}
