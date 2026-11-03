{ pkgs, ... }:

let
        duckstation-appimage = pkgs.callPackage ./emulation/duckstation.nix { };
in

{
        home.packages = [
                duckstation-appimage
        ];
}
