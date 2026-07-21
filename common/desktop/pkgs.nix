{ pkgs, ... }:
{
        nixpkgs.config.permittedInsecurePackages = [ "electron-39.8.10" ];
        home.packages = [
                pkgs.bitwarden-desktop
                pkgs.copyq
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
                pkgs.baobab

        ];
}
