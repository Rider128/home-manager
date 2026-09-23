{
        config,
        pkgs,
        lib,
        ...
}:
{
        nixpkgs.config.allowUnfreePredicate = _: true;

        home.username = "matthieu";
        home.homeDirectory = "/home/matthieu";

        home.packages = [
                pkgs.vesktop
                pkgs.gnome-disk-utility
                pkgs.mission-center
                pkgs.discord
                pkgs.ludusavi
                pkgs.osu-lazer-bin
                pkgs.obs-studio
                pkgs.godot
                pkgs.vlc
        ];
}
