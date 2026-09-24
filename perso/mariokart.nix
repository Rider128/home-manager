{ pkgs, ... }:

let
        wheelwizard = pkgs.callPackage ./wheelwizard.nix { };
in
{
        home.packages = [
                wheelwizard
        ];
}
