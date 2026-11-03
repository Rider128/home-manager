{ pkgs, ... }:

let
        opensave = pkgs.callPackage ./opensave.nix { };
in
{
        systemd.user.services.opensave = {
                Unit = {
                        Description = "OpenSave background sync daemon";
                        After = [ "network-online.target" ];
                        Wants = [ "network-online.target" ];
                };

                Service = {
                        ExecStart = "${opensave}/bin/opensave-cli daemon";
                        Restart = "on-failure";
                        RestartSec = "5s";
                };

                Install = {
                        WantedBy = [ "default.target" ];
                };
        };

}
