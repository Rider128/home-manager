{
  description = "Home Manager configuration of matthieu";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixgl.url = "github:guibou/nixGL";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:notashelf/nvf";
      # You can override the input nixpkgs to follow your system's
      # instance of nixpkgs. This is safe to do as nvf does not depend on a binary cache.
      inputs.nixpkgs.follows = "nixpkgs";
      # Optionally, you can also override individual plugins
      # for example:
      inputs.obsidian-nvim.follows = "obsidian-nvim"; # <- this will use the obsidian-nvim from your inputs
    };
    epnix.url = "github:epics-extensions/epnix/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nvf,
      epnix,
      ...
    }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        overlays = [
          epnix.overlays.default

        ];
        epnix = epnix.x86_64-linux.default;

      };

    in
    {
      homeConfigurations.pro = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        # Specify your home configuration modules here, for example,
        # the path to your home.nix.
        modules = [
          nvf.homeManagerModules.default
          ./pro
          ./common
        ];
      };
      homeConfigurations.perso = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [
          {
            home.username = "matthieu";
            home.homeDirectory = "/home/matthieu";
          }
          nvf.homeManagerModules.default
          ./perso
          ./common
        ];
      };
      homeConfigurations.mac-matthieu = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "aarch64-darwin";
        };
        modules = [
          {
            home.username = "matthieudaniel-thomas";
            home.homeDirectory = "/Users/matthieudaniel-thomas";
          }
          nvf.homeManagerModules.default
          ./common/cli
          ./common/home.nix
          ./common/desktop/ghostty.nix
        ];
      };
    };
}
