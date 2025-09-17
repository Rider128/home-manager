{ pkgs, lib, ... }:
{

  # To use the good version of nix
  nix = {
    package = lib.mkForce pkgs.nixVersions.nix_2_28;
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
  home.stateVersion = "24.11"; # Please read the comment before changing.
}
