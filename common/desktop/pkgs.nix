{ pkgs, ... }:
{
  home.packages = [

    pkgs.copyq
    pkgs.bitwarden-desktop
    #pkgs.drawio
    pkgs.warp-terminal
    pkgs.element-desktop
    pkgs.remmina
    #pkgs.termius
    pkgs.endeavour
    pkgs.picocom
    pkgs.wireshark
    pkgs.xfce.thunar
    pkgs.flameshot
    pkgs.inkscape
    pkgs.gimp
    pkgs.pavucontrol
    pkgs.lens
    pkgs.filezilla
    pkgs.kitty

  ];
}
