{ config, pkgs, ... }:
{
        imports = [
                ./chromium.nix
                ./dunst.nix
        ];

        xdg.mime.enable = true;
        xdg.systemDirs.data = [ "${config.home.homeDirectory}/.nix-profile/share/applications" ];
        home.sessionVariables.BROWSER = "chromium";

        home.packages = [
                pkgs.nerd-fonts.jetbrains-mono

                # Linux-specific desktop
                pkgs.copyq
                pkgs.remmina
                pkgs.endeavour
                pkgs.thunar
                pkgs.flameshot
                pkgs.pavucontrol
                pkgs.fractal
                pkgs.baobab

                # Heavy graphics apps (Linux only)
                pkgs.wireshark
                pkgs.inkscape
                pkgs.gimp
                pkgs.filezilla
        ];
}
