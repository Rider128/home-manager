{
  config,
  pkgs,
  lib,
  ...
}: {
  nix = {
    package = pkgs.nix;
    settings.experimental-features = ["nix-command" "flakes"];
  };

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "md271228";
  home.homeDirectory = "/home/md271228";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "23.05"; # Please read the comment before changing.
  nixpkgs.config.allowUnfreePredicate = _: true;
  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    #CLI tools
    pkgs.alejandra
    pkgs.vale
    pkgs.starship
    pkgs.git

    #Desktop tools
    pkgs.buttercup-desktop
    pkgs.bitwarden
    pkgs.drawio
    pkgs.element-desktop
  ];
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
    EDITOR = "neovim";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  #Vscode
  programs.vscode = {
    enable = true;
    extensions = with pkgs.vscode-extensions; [
      dracula-theme.theme-dracula
      yzhang.markdown-all-in-one
      github.copilot
    ];
  };

  #Chromium
  programs.chromium = {
    enable = true;
    commandLineArgs = [
      #if the host have a policy to disable sandboxing
      #"--no-sandbox"
    ];

    #extraOpts = {
    #  "BrowserSignin" = 0;
    #  "SyncDisabled" = true;
    #  "PasswordManagerEnabled" = false;
    #};

    extensions = [
      {id = "heflipieckodmcppbnembejjmabajjjj";} #Buttercup
      {id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";} #Ublock origin
      {id = "nngceckbapebfimnlniiiahkandclblb";} #Bitwarden
      {id = "oldceeleldhonbafppcapldpdifcinji";} #Drawio
    ];
  };

  #neovim
  programs.neovim = {
    enable = true;
  };
}
