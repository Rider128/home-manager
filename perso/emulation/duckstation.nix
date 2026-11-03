{
        lib,
        appimageTools,
        fetchurl,
}:

let
        version = "0.1-11894";
        pname = "duckstation";
        name = "duckstation";

        src = fetchurl {
                url = "https://github.com/stenzek/duckstation/releases/download/v${version}/Duckstation-x64.AppImage";
                hash = "sha256-EsTF7W1np5qbQQh3pdqsFe32olvGK3AowGWjqHPEfoM=";
        };

        appimageContents = appimageTools.extractType1 { inherit name src; };
in
appimageTools.wrapType2 rec {
        inherit pname version src;

        extraInstallCommands = ''
                substituteInPlace $out/share/applications/${pname}.desktop \
                  --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
        '';

        meta = {
                description = "Duckstation";
                homepage = "https://github.com/stenzek/duckstation";
                platforms = [ "x86_64-linux" ];
        };
}
