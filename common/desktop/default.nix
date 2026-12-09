{ lib, pkgs, ... }:
{
  imports = [
    ./pkgs.nix
    ./vscode.nix
    ./ghostty.nix
    ./zmk.nix
  ];

  # Only desktop profiles use Bitwarden as their SSH agent.
  programs.zsh.initContent = lib.mkOrder 1100 ''
    ${
      if pkgs.stdenv.isDarwin then
        "export SSH_AUTH_SOCK=$HOME/Library/Containers/com.bitwarden.desktop/Data/.bitwarden-ssh-agent.sock"
      else
        "export SSH_AUTH_SOCK=$HOME/.bitwarden-ssh-agent.sock"
    }
  '';
}
