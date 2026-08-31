{ pkgs, ... }:
{
  nixpkgs.config.permittedInsecurePackages = [ "electron-39.8.10" ];
  home.packages = [
    # Apps desktop communes (Linux + macOS)
    pkgs.bitwarden-desktop
    #pkgs.drawio
    pkgs.kitty
    pkgs.logseq
  ];
}