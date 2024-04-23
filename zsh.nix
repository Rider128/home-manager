{pkgs, ...}: {
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    initExtra = ''
      bindkey "^[[1;5C" forward-word
      bindkey "^[[1;5D" backward-word

      bindkey '^R' history-incremental-search-backward

      eval $(keychain --eval ~/.ssh/id_ed25519* --quiet)
      eval $(keychain --eval --agents ssh --quick --quiet)

      # Anonyme ssh alias for ssh-agent
      alias ssha="ssh -o "UserKnownHostsFile=/dev/null" -o "StrictHostKeyChecking=no" "

      source ${pkgs.nix-index}/etc/profile.d/command-not-found.sh
    '';
  };
}
