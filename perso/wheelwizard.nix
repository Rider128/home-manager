{
        lib,
        buildDotnetModule,
        buildFHSEnv,
        desktop-file-utils,
        dotnetCorePackages,
        fetchFromGitHub,
        makeWrapper,
        # Dépendances graphiques et UI Avalonia
        libglvnd,
        libxkbcommon,
        wayland,
        xorg,
        # Toolchain C/C++ et runtime WiiCompiled
        gcc,
        glibc,
        binutils,
        cmake,
        ninja,
        zlib,
        icu,
        openssl,
        SDL2,
        alsa-lib,
        vulkan-loader,
}:

let
        wheelwizard-unwrapped = buildDotnetModule (finalAttrs: {
                pname = "wheelwizard";
                version = "2.5.7";

                src = fetchFromGitHub {
                        owner = "TeamWheelWizard";
                        repo = "WheelWizard";
                        tag = "v${finalAttrs.version}";
                        hash = "sha256-bN0GtoPrMK5+cd7pTf+uRpVab8opTkCm22m4n4Uss8o=";
                };

                postPatch = ''
                        rm -f .config/dotnet-tools.json
                '';

                projectFile = "WheelWizard";
                buildType = "Release";
                dotnet-sdk = dotnetCorePackages.sdk_10_0-bin;
                dotnet-runtime = dotnetCorePackages.runtime_10_0-bin;
                nugetDeps = ./deps.json;

                nativeBuildInputs = [
                        makeWrapper
                        desktop-file-utils
                ];

                runtimeDeps = [
                        libglvnd
                        libxkbcommon
                        wayland
                ];

                installPhase = ''
                        runHook preInstall

                        mkdir -p $out/lib/wheelwizard $out/bin
                        cp -r WheelWizard/bin/Release/net10.0/*/* $out/lib/wheelwizard/

                        makeWrapper $out/lib/wheelwizard/WheelWizard $out/bin/WheelWizard \
                          --prefix PATH : ${lib.makeBinPath [ finalAttrs.dotnet-runtime ]}

                        install -Dm444 Flatpak/io.github.TeamWheelWizard.WheelWizard.desktop -t $out/share/applications
                        install -Dm444 Flatpak/io.github.TeamWheelWizard.WheelWizard-url-handler.desktop -t $out/share/applications
                        install -Dm444 Flatpak/io.github.TeamWheelWizard.WheelWizard.png $out/share/icons/hicolor/256x256/apps/io.github.TeamWheelWizard.WheelWizard.png

                        runHook postInstall
                '';

                postFixup = ''
                        rm -f $out/bin/*.{so,dylib}
                '';

                meta = {
                        description = "WheelWizard, Retro Rewind Launcher";
                        homepage = "https://github.com/TeamWheelWizard/WheelWizard";
                        license = lib.licenses.gpl3;
                        platforms = lib.platforms.linux;
                        mainProgram = "WheelWizard";
                };
        });
in
buildFHSEnv {
        name = "WheelWizard";

        targetPkgs = pkgs: [
                wheelwizard-unwrapped

                # Compilateurs et headers
                gcc
                gcc.cc
                gcc.cc.lib
                glibc
                glibc.dev
                binutils
                cmake
                ninja

                # Bibliothèques multimédia pour le jeu recompilé
                libglvnd
                libxkbcommon
                wayland
                vulkan-loader
                SDL2
                alsa-lib
                zlib
                icu
                openssl
                xorg.libX11
                xorg.libXcursor
                xorg.libXrandr
                xorg.libXi
        ];
        extraBuildCommands = ''
                mkdir -p usr/lib/gcc
                # Lien direct vers tous les triplets GCC fournis par Nixpkgs
                ln -s ${gcc.cc}/lib/gcc/* usr/lib/gcc/

                # Alias vers les triplets standards attendus par les toolchains Debian/Ubuntu/Arch
                GCC_DIR=$(ls -d ${gcc.cc}/lib/gcc/*/* | head -n 1)
                GCC_VER=$(basename "$GCC_DIR")

                mkdir -p usr/lib/gcc/x86_64-linux-gnu
                ln -s "$GCC_DIR" "usr/lib/gcc/x86_64-linux-gnu/$GCC_VER"

                mkdir -p usr/lib/gcc/x86_64-pc-linux-gnu
                ln -s "$GCC_DIR" "usr/lib/gcc/x86_64-pc-linux-gnu/$GCC_VER"

                # Liens directs dans /usr/lib et /lib64 pour lld
                mkdir -p usr/lib lib64
                ln -s "$GCC_DIR"/crt*.o usr/lib/ || true
                ln -s "$GCC_DIR"/libgcc*.a usr/lib/ || true
        '';

        # Paramètres d'environnement du conteneur bwrap
        extraBwrapArgs = [
                "--setenv"
                "APPIMAGE_EXTRACT_AND_RUN"
                "1"
                "--setenv"
                "CC"
                "gcc"
                "--setenv"
                "CXX"
                "g++"
        ];

        # Expose les chemins GCC et C headers aux sous-processus
        profile = ''
                export LIBRARY_PATH="/usr/lib/gcc/${
                        gcc.cc.targetPrefix or "x86_64-unknown-linux-gnu"
                }/${gcc.version}:/usr/lib64:/usr/lib:$LIBRARY_PATH"
        '';

        runScript = "${wheelwizard-unwrapped}/bin/WheelWizard";

        # Réécriture du fichier .desktop pour invoquer le wrapper FHS
        extraInstallCommands = ''
                mkdir -p $out/share
                cp -r ${wheelwizard-unwrapped}/share/* $out/share/

                for desktopFile in $out/share/applications/*.desktop; do
                  substituteInPlace "$desktopFile" \
                    --replace-warn "${wheelwizard-unwrapped}/bin/WheelWizard" "$out/bin/WheelWizard" \
                    --replace-warn "Exec=WheelWizard" "Exec=$out/bin/WheelWizard"
                done
        '';

        passthru = {
                unwrapped = wheelwizard-unwrapped;
        };

        meta = wheelwizard-unwrapped.meta;
}
