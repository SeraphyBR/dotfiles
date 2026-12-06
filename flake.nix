{
  description = "SeraphyBR dotfiles and multi-host NixOS configuration";

  inputs = {
    # Include pinned Git submodules (Awesome extensions and ranger plugin).
    self.submodules = true;

    # Keep the VM on the exact NixOS release family it currently runs.
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

    home-manager = {
      url = "https://github.com/nix-community/home-manager/archive/refs/heads/release-26.11.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }:
    {
      nixosConfigurations = {
        vmware = nixpkgs.lib.nixosSystem {
          system = "aarch64-linux";
          specialArgs = { inherit inputs; };

          modules = [
            ./nix/hosts/vmware/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "hm-backup";
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.users.seraphybr = import ./nix/hosts/vmware/home.nix;
            }
          ];
        };

        y530 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };

          modules = [
            ./nix/hosts/y530/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.backupFileExtension = "hm-backup";
              home-manager.extraSpecialArgs = { inherit inputs; };
            }
          ];
        };
      };
    };
}
