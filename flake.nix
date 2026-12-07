{
  description = "SeraphyBR dotfiles and multi-host NixOS configuration";

  inputs = {
    # Include pinned Git submodules (Awesome extensions and ranger plugin).
    self.submodules = true;

    # Keep hosts aligned on the NixOS 26.11 release family.
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

    home-manager = {
      url = "https://github.com/nix-community/home-manager/archive/refs/heads/release-26.11.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole = {
      url = "github:noctalia-dev/luciole";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Kept intentionally without `follows = "nixpkgs"` so packages stay aligned
    # with Numtide's tested unstable pin and hit https://cache.numtide.com.
    llm-agents = {
      url = "https://github.com/numtide/llm-agents.nix/archive/refs/heads/main.tar.gz";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }:
    let
      # Available desktop ricing profiles, independent of host hardware.
      ricings = {
        gnome-default = ./ricing/gnome-default/system.nix;
        awesome-legacy = ./ricing/awesome-legacy/system.nix;
        noctalia-umbriel = ./ricing/noctalia-umbriel/system.nix;
      };

      mkHost = { system, hostConfig, homeConfig, defaultRicing, extraRicings ? [ ] }:
        let
          baseModules = [
            { nixpkgs.hostPlatform = system; }
            hostConfig
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "hm-backup";
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.users.seraphybr = import homeConfig;
            }
          ];
        in
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };

          modules = baseModules ++ [
            ricings.${defaultRicing}
            {
              # Build each extra ricing cleanly against the base host without
              # inheriting the default ricing (no mkForce overrides needed).
              specialisation = builtins.listToAttrs (map (name: {
                inherit name;
                value = {
                  inheritParentConfig = false;
                  configuration.imports = baseModules ++ [ ricings.${name} ];
                };
              }) extraRicings);
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        vmware = mkHost {
          system = "aarch64-linux";
          hostConfig = ./nix/hosts/vmware/configuration.nix;
          homeConfig = ./nix/hosts/vmware/home.nix;
          defaultRicing = "noctalia-umbriel";
          extraRicings = [ "gnome-default" "awesome-legacy" ];
        };

        y530 = mkHost {
          system = "x86_64-linux";
          hostConfig = ./nix/hosts/y530/configuration.nix;
          homeConfig = ./nix/hosts/y530/home.nix;
          defaultRicing = "awesome-legacy";
          extraRicings = [ ];
        };
      };
    };
}
