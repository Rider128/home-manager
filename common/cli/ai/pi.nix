{
  pkgs,
  lib,
  piCodingAgent,
  ...
}:
let
  jsonFormat = pkgs.formats.json { };

  defaultSettings = {
    enableAnalytics = false;
    enableInstallTelemetry = false;
  };

  settingsSeed = jsonFormat.generate "pi-agent-settings-default.json" defaultSettings;
in
{
  home.packages = [ piCodingAgent ];

  # Ship the defaults into the agent directory, but do not overwrite a
  # settings.json that Pi (or the user) has already created.
  home.file.".pi/agent/.settings.default.json".source = settingsSeed;

  home.activation.piAgentSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    pi_settings="$HOME/.pi/agent/settings.json"
    if [ ! -e "$pi_settings" ]; then
      $DRY_RUN_CMD mkdir -p "$(dirname "$pi_settings")"
      $DRY_RUN_CMD cp -f "$HOME/.pi/agent/.settings.default.json" "$pi_settings"
      $DRY_RUN_CMD chmod u+w "$pi_settings"
    fi
  '';
}
