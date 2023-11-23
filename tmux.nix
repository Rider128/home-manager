{
  pkgs,
  config,
  lib,
  ...
}: {
  # Tmux
  programs.tmux = {
    enable = true;
    extraConfig = "
    set-option -g default-shell /volatile/home/md271228/.local/state/nix/profile/bin/zsh
    set-option -g mouse on

    ";
    plugins = with pkgs; [
      tmuxPlugins.better-mouse-mode

      {
        plugin = tmuxPlugins.resurrect;
        extraConfig = "
          set -g @resurrect-strategy-vim 'session'
          set -g @resurrect-strategy-nvim 'session'
          set -g @resurrect-capture-pane-contents 'on'


        ";
      }

      {
        plugin = tmuxPlugins.continuum;
        extraConfig = ''
          set -g @continuum-restore 'on'
          set -g @continuum-save-interval '15'
          set -g @continum-boot 'on'
        '';
      }
    ];
  };
}
