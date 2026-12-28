{
  description = "SeraphyBR dotfiles and multi-host NixOS configuration";

  inputs = {
    # Include pinned Git submodules (Awesome extensions and ranger plugin).
    self.submodules = true;

    # Keep hosts aligned on the NixOS 26.11 release family.
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

    home-manager = {
      url = "git+https://github.com/nix-community/home-manager?ref=release-26.11&shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "git+https://github.com/nix-darwin/nix-darwin?ref=nix-darwin-26.11&shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole = {
      url = "github:noctalia-dev/luciole";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Kept intentionally without `follows = "nixpkgs"` so packages stay aligned
    # with Numtide's tested unstable pin and hit https://cache.numtide.com.
    llm-agents = {
      url = "git+https://github.com/numtide/llm-agents.nix?ref=main&shallow=1";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, nix-darwin, ... }:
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
                  configuration = {
                    imports = baseModules ++ [ ricings.${name} ];
                    # Write the active specialisation name to /etc/specialisation so `nh os switch`
                    # preserves it automatically: https://github.com/nix-community/nh#specialisations-support
                    environment.etc.specialisation.text = name;
                  };
                };
              }) extraRicings);
            }
          ];
        };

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

      darwinConfigurations = {
        macbook = mkDarwinHost {
          system = "aarch64-darwin";
          hostConfig = ./nix/hosts/macbook/configuration.nix;
          homeConfig = ./nix/hosts/macbook/home.nix;
        };
      };
    };
}
