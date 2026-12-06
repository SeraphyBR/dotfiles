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
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }:
    let
      mkHost = { system, hostConfig, homeConfig }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };

          modules = [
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
        };
    in
    {
      nixosConfigurations = {
        vmware = mkHost {
          system = "aarch64-linux";
          hostConfig = ./nix/hosts/vmware/configuration.nix;
          homeConfig = ./nix/hosts/vmware/home.nix;
        };

        y530 = mkHost {
          system = "x86_64-linux";
          hostConfig = ./nix/hosts/y530/configuration.nix;
          homeConfig = ./nix/hosts/y530/home.nix;
        };
      };
    };
}
