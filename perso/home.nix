{
  config,
  pkgs,
  lib,
  ...
}: {
  nix = {
    package = pkgs.nixVersions.nix_2_23;
    settings.experimental-features = ["nix-command" "flakes"];
  };

  #Compatibility with generic linux

  targets.genericLinux.enable = true;
  xdg.mime.enable = true;
  xdg.systemDirs.data = ["${config.home.homeDirectory}/.nix-profile/share/applications"];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "matthieu";
  home.homeDirectory = "/home/matthieu";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.05"; # Please read the comment before changing.
  nixpkgs.config.allowUnfreePredicate = _: true;
  # The home.packages option allows you to install Nix packages into your
  # environment.

  #wayland.windowManager.hyprland.enable = true;
  #
  #wayland.windowManager.hyprland.extraConfig = ''
  #  # window resize
  #
  #  submap = resize
  #  binde = , right, resizeactive, 10 0
  #  binde = , left, resizeactive, -10 0
  #  binde = , up, resizeactive, 0 -10
  #  binde = , down, resizeactive, 0 10
  #  bind = , escape, submap, reset
  #  submap = reset
  #'';

  #services.hyprpaper.enable = true;

  home.packages = [
    #CLI tools
    pkgs.alejandra
    pkgs.vale
    pkgs.git
    pkgs.quarto
    pkgs.nix-output-monitor
    pkgs.sshuttle
    pkgs.shfmt
    pkgs.nerdfonts
    pkgs.termshark
    pkgs.nil
    pkgs.dotnet-sdk_8
    pkgs.ollama
    pkgs.kubectl
    pkgs.k9s
    pkgs.gitoxide
    pkgs.colmena
    pkgs.cmake
    pkgs.restic
    pkgs.keychain
    pkgs.freshfetch
    pkgs.poetry

    #Desktop tools
    pkgs.copyq
    pkgs.buttercup-desktop
    pkgs.bitwarden
    #pkgs.drawio
    pkgs.warp-terminal
    pkgs.element-desktop
    pkgs.remmina
    pkgs.termius
    pkgs.endeavour
    pkgs.gnome.gnome-boxes
    pkgs.picocom
    pkgs.wireshark
    pkgs.xfce.thunar
    pkgs.flameshot
    pkgs.inkscape
    pkgs.gimp
    pkgs.hyprlock
    pkgs.pavucontrol
    pkgs.lens
    pkgs.filezilla
    pkgs.handbrake
    pkgs.discord
  ];

  # Services
  services.clipman.enable = false;

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # You can also manage environment variables but you will have to manually
  # source
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/matthieu/etc/profile.d/hm-session-vars.sh
  #
  # if you don't want to manage your shell through Home Manager.
  home.sessionVariables = {
    EDITOR = "nvim";
    BROWSER = "chromium";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  #neovim

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  #programs.alacritty = {
  #  enable = true;
  #};
}
