{
        lib,
        buildGoModule,
        fetchFromGitHub ? null,
}:

buildGoModule rec {
        pname = "opensave";
        version = "2.4.1";

        src = fetchFromGitHub {
                owner = "liquid-co";
                repo = "opensave";
                rev = "v${version}";
                hash = "sha256-dxz9zQo7oeRgHmi4JM4iojiFMb0wM3h93Qk/8FTHkp8=";
        };

        subPackages = [
                "cmd/opensave-cli"
                "cmd/opensave-relay"
        ];

        vendorHash = "sha256-U2Rz0nn/DXkXboORlGaViZ8K3cfMniQ0eNCj7kY6nrU=";
        ldflags = [
                "-s"
                "-w"
                "-X main.version=${version}"
        ];

        meta = with lib; {
                description = "Opensave";
                mainProgram = "opensave";
        };
}
