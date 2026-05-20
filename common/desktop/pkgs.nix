{ pkgs, ... }:
{
  home.packages = [

    pkgs.copyq
    pkgs.bitwarden-desktop
    #pkgs.drawio
    pkgs.remmina
    pkgs.endeavour
    pkgs.wireshark
    pkgs.xfce.thunar
    pkgs.flameshot
    pkgs.inkscape
    pkgs.gimp
    pkgs.pavucontrol
    pkgs.filezilla
    pkgs.kitty
    pkgs.fractal
    pkgs.ghostty
    pkgs.logseq

  ];
}
