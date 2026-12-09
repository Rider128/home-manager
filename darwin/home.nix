{ pkgs, ... }:
{
        home.username = "matthieudaniel-thomas";
        home.homeDirectory = "/Users/matthieudaniel-thomas";

        programs.jujutsu.settings.user = {
                name = "Matthieu Daniel-Thomas";
                email = "matthieu.daniel.thomas.2@gmail.com";
        };
        home.packages = with pkgs; [
                lima
        ];
}
