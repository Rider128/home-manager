{
        config,
        pkgs,
        lib,
        ...
}:
{

        nixpkgs.config.allowUnfreePredicate = _: true;
        #Compatibility with generic linux

        targets.genericLinux.enable = true;
        xdg.enable = true;
        xdg.mime.enable = true;
        xdg.systemDirs.data = [ "${config.home.homeDirectory}/.nix-profile/share/applications" ];
        home.packages = [
                pkgs.vesktop
                pkgs.gnome-disk-utility
                pkgs.mission-center
                pkgs.discord
                pkgs.ludusavi
                pkgs.osu-lazer-bin
                pkgs.obs-studio
                pkgs.godot

        ];

}
