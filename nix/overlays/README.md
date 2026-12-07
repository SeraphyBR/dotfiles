# Nixpkgs Overlays

Custom overlays adjusting or pinning packages from `nixpkgs`.

- [`awesome-pinned.nix`](awesome-pinned.nix) — Pins `awesome` to upstream master revision `e63e0de` (`2026-12-06`) and adds `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` for CMake 4 build compatibility.
- [`vimix-gtk-themes.nix`](vimix-gtk-themes.nix) — Restores `vinceliuice/vimix-gtk-themes` (removed from nixpkgs 26.11 due to legacy GTK2/murrine deps), building `vimix-dark-compact-beryl` with GTK3 and GTK4 support via `sassc`.
- [`wlroots-vmwgfx.nix`](wlroots-vmwgfx.nix) + [`wlroots-vmwgfx.patch`](wlroots-vmwgfx.patch) — VMware-only `wlroots_0_20` patch adding `DRM_VMW_UNREF_SURFACE` fallback when `drmCloseBufferHandle` fails with `EINVAL` on `vmwgfx` TTM handles (imported only by [`nix/hosts/vmware/configuration.nix`](../hosts/vmware/configuration.nix)).

Review overlays alongside [`flake.lock`](../../flake.lock) and the Awesome submodules under [`ricing/awesome-legacy/home/.config/awesome/`](../../ricing/awesome-legacy/home/.config/awesome/) before updating revisions.
