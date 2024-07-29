{
  description = "Home Manager configuration of matthieu";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixgl.url = "github:guibou/nixGL";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    home-manager,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    homeConfigurations.pro = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;

      # Specify your home configuration modules here, for example,
      # the path to your home.nix.
      modules = [
        ./home.nix
        ./tmux.nix
        ./zsh.nix
        ./vscode.nix
        ./chromium.nix
        ./polybar.nix
        ./dunst.nix
        ./neovim.nix
      ];
    };
    homeConfigurations.perso = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules = [
        ./perso
        

      ];

    };
    
  };
}
