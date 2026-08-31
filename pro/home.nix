{
  config,
  pkgs,
  lib,
  ...
}:
{
  nixpkgs.config.allowUnfreePredicate = _: true;

  home.username = "md271228";
  home.homeDirectory = "/home/md271228";

  home.packages = [
    pkgs.bluetui
    pkgs.element-desktop
  ];
}
