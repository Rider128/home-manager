{ pkgs, ... }:
{
  # Generic Linux compatibility (non-NixOS), including CLI-only hosts.
  targets.genericLinux.enable = true;
  xdg.enable = true;
  home.packages = [ pkgs.picocom ];
}
