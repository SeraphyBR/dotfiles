# Nixpkgs Overlays

Custom overlays adjusting or pinning packages from `nixpkgs`.

- [`awesome-pinned.nix`](awesome-pinned.nix) — Pins `awesome` to upstream master revision `e63e0de` (`2026-12-06`) and adds `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` for CMake 4 build compatibility.

Review [`awesome-pinned.nix`](awesome-pinned.nix) alongside [`flake.lock`](../../flake.lock) and the Awesome submodules under [`ricing/awesome-legacy/home/.config/awesome/`](../../ricing/awesome-legacy/home/.config/awesome/) before updating the AwesomeWM revision.
