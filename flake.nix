{
        description = "Home Manager configuration of matthieu";

        inputs = {
                # Specify the source of Home Manager and Nixpkgs.
                nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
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
                        inputs.obsidian-nvim.follows = "obsidian-nvim";
                };
                epnix.url = "github:epics-extensions/epnix/nixos-25.11";
                sops-nix = {
                        url = "github:Mic92/sops-nix";
                        inputs.nixpkgs.follows = "nixpkgs";
                };
        };

        outputs =
                {
                        nixpkgs,
                        home-manager,
                        nvf,
                        epnix,
                        sops-nix,
                        ...
                }:
                let
                        pkgs = import nixpkgs {
                                system = "x86_64-linux";
                                overlays = [ epnix.overlays.default ];
                                epnix = epnix.x86_64-linux.default;
                        };
                        pkgsDarwin = import nixpkgs {
                                system = "aarch64-darwin";
                        };
                        # Base modules communs à tous les profils Linux
                        linuxBase = [
                                nvf.homeManagerModules.default
                                sops-nix.homeManagerModules.default
                                ./common
                                ./linux
                                ./secrets/secret.nix
                        ];
                in
                {
                        homeConfigurations.pro = home-manager.lib.homeManagerConfiguration {
                                pkgs = pkgs;
                                modules = linuxBase ++ [ ./pro ];
                        };

                        homeConfigurations.perso = home-manager.lib.homeManagerConfiguration {
                                pkgs = pkgs;
                                modules = linuxBase ++ [ ./perso ];
                        };

                        homeConfigurations.mac-matthieu = home-manager.lib.homeManagerConfiguration {
                                pkgs = pkgsDarwin;
                                modules = [
                                        nvf.homeManagerModules.default
                                        sops-nix.homeManagerModules.default
                                        ./common
                                        ./darwin
                                        ./perso/ssh.nix
                                        ./secrets/secret.nix
                                ];
                        };
                };
}
