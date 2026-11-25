{
        lib,
        buildGoModule,
        buildNpmPackage,
        fetchFromGitHub,
        pkg-config,
        gtk3,
        webkitgtk_4_1,
        libayatana-appindicator,
}:

let
        version = "2.4.1";
        src = fetchFromGitHub {
                owner = "liquid-co";
                repo = "opensave";
                rev = "v${version}";
                hash = "sha256-dxz9zQo7oeRgHmi4JM4iojiFMb0wM3h93Qk/8FTHkp8=";
        };

        frontend = buildNpmPackage {
                pname = "opensave-frontend";
                inherit version;
                src = "${src}/cmd/opensave-app/frontend";
                npmDepsHash = "sha256-5Tq52Rz/hmunrslINqn8G89z6hI9dBE3UEFaqhDFZOQ=";
                npmBuildScript = "build";

                installPhase = ''
                        runHook preInstall
                        mkdir -p $out
                        cp -r dist $out/dist
                        runHook postInstall
                '';
        };
in
buildGoModule rec {
        pname = "opensave";
        inherit version src;

        nativeBuildInputs = [ pkg-config ];

        buildInputs = [
                gtk3
                webkitgtk_4_1
                libayatana-appindicator
        ];

        tags = [
                "desktop"
                "production"
                "webkit2_41"
        ];

        preBuild = ''
                mkdir -p cmd/opensave-app/frontend/dist
                cp -r ${frontend}/dist/. cmd/opensave-app/frontend/dist/
        '';

        subPackages = [
                "cmd/opensave-cli"
                "cmd/opensave-relay"
                "cmd/opensave-app"
        ];

        vendorHash = "sha256-U2Rz0nn/DXkXboORlGaViZ8K3cfMniQ0eNCj7kY6nrU=";
        ldflags = [
                "-s"
                "-w"
                "-X main.version=${version}"
                "-X github.com/opensave/opensave/internal/version.Version=${version}"
        ];

        meta = with lib; {
                description = "Opensave";
                mainProgram = "opensave-app";
        };
}
