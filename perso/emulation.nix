{ pkgs, ... }:

let
        duckstation = pkgs.callPackage ./emulation/duckstation.nix;
in

{
        home.packages = with pkgs; [
                duckstation
        ];
}
