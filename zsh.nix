{pkgs, ...}: {
  programs.zsh = {
    enable = true;
    enableAutosuggestions = true;
    initExtra = ''
      bindkey "^[[1;5C" forward-word
      bindkey "^[[1;5D" backward-word
      eval $(keychain --eval --agents ssh ~/.ssh/id_ed25519 --quiet)
      eval $(keychain --eval --agents ssh ~/.ssh/id_ed25519_nix_remote_builder --quiet)
    '';
  };
}
