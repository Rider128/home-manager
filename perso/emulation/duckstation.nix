{
        lib,
        appimageTools,
        fetchurl,
}:

let
        pname = "duckstation";
        version = "0.1-11894";

        src = fetchurl {
                url = "https://github.com/stenzek/duckstation/releases/download/v${version}/Duckstation-x64.AppImage";
                hash = "sha256-wv0mJXrFz+/k93thsEuP4pn5xODPa4UfxSWcgVl5Rmo=";
        };

        # Type 2 pour les AppImages modernes
        appimageContents = appimageTools.extractType2 {
                inherit pname version src;
        };
in
appimageTools.wrapType2 rec {
        inherit pname version src;
        # Bibliothèques système requises pour Qt 6, X11, Wayland et le rendu graphique
        extraPkgs =
                pkgs: with pkgs; [
                        # Résout: "xcb-cursor0 or libxcb-cursor0 is needed"
                        xorg.libxcb
                        xorg.xcbutilcursor
                        xorg.xcbutilkeysyms
                        xorg.xcbutilimage
                        xorg.xcbutilwm
                        xorg.xcbutilrenderutil

                        # Support Wayland
                        wayland
                        wayland-protocols
                        qt6.qtwayland

                        # Pilotes graphiques et audio
                        libGL
                        vulkan-loader
                        libpulseaudio
                ];

        extraInstallCommands = ''
                # Trouver et installer automatiquement le fichier .desktop extrait
                desktop_file=$(find ${appimageContents} -maxdepth 2 -name "*.desktop" | head -n 1)
                if [ -n "$desktop_file" ]; then
                  install -m 444 -D "$desktop_file" $out/share/applications/${pname}.desktop
                  # Remplacer la commande d'exécution par le binaire généré par wrapType2
                  substituteInPlace $out/share/applications/${pname}.desktop \
                    --replace-fail 'Exec=AppRun' 'Exec=${pname}' || true
                fi

                # Trouver et installer l'icône principale si présente
                icon_file=$(find ${appimageContents} -maxdepth 2 -name "*.png" -o -name "*.svg" | head -n 1)
                if [ -n "$icon_file" ]; then
                  install -m 444 -D "$icon_file" $out/share/pixmaps/${pname}.png
                fi
        '';
        meta = with lib; {
                description = "PlayStation 1, Sony PlayStation (PSX) emulator";
                homepage = "https://github.com/stenzek/duckstation";
                mainProgram = "duckstation";
                platforms = [ "x86_64-linux" ];
        };
}
