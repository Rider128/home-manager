{
  config,
  pkgs,
  ...
}: let
  mypolybar = pkgs.polybar.override {
    alsaSupport = true;
    githubSupport = true;
    mpdSupport = true;
    pulseSupport = true;
  };
in {
  # theme adapted from: https://github.com/adi1090x/polybar-themes#-polybar-5

  services.polybar = {
    enable = true;
    package = mypolybar;
    config = ./config.ini;
    extraConfig = builtins.readFile ./config.ini;
    script = ''
      polybar bottom
    '';
  };
}
