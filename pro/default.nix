{
        imports = [
                ./home.nix
        ];

        targets.genericLinux.gpu.enable = false;
        xdg.mime.enable = false;

        programs.atuin = {
                enable = true;
                enableZshIntegration = true;
                settings.auto_sync = false;
        };
}
