{
  description = "Haiko's macOS configuration managed with nix-darwin and Home Manager";

  inputs = {
    # Keep all modules on the same Darwin-compatible nixpkgs release.
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    nix-search-cli.url = "github:peterldowns/nix-search-cli";
    nix-search-cli.inputs.nixpkgs.follows = "nixpkgs";
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
  };

  outputs = inputs@{ self, nix-darwin, nix-homebrew, home-manager, nixpkgs, nixpkgs-unstable, ... }:
    let
      user = "haiko";
    in
    {
      darwinConfigurations."mac" = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit user; };

        modules = [
          ./configuration.nix
          nix-homebrew.darwinModules.nix-homebrew
          home-manager.darwinModules.home-manager
          ({ pkgs, ... }: {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              inherit user;
              devenvPackage = nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.devenv;
              nixSearchPackage = inputs.nix-search-cli.packages.${pkgs.stdenv.hostPlatform.system}.nix-search;
            };
            home-manager.users.${user} = import ./home.nix;
          })
          inputs.determinate.darwinModules.default
          {
            determinateNix.enable = true;
          }
        ];
      };
    };
}
