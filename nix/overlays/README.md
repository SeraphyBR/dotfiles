# Nixpkgs overlays

Overlays adjust or replace packages provided by the pinned Nixpkgs input.

- [`awesome-pinned.nix`](awesome-pinned.nix) preserves the upstream AwesomeWM revision selected for the legacy setup and its build compatibility adjustments.

Review the overlay and lock file together before changing the Awesome revision. External extensions and forks are tracked as submodules under the profile's `home/.config/awesome/` tree.
