{ pkgs, ... }:
{

  home.packages = [

    pkgs.nixd
    pkgs.nixfmt-rfc-style
    pkgs.vale
    pkgs.git
    pkgs.nix-output-monitor
    pkgs.sshuttle
    pkgs.shfmt
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.termshark
    pkgs.nil
    pkgs.ollama
    pkgs.kubectl
    pkgs.gitoxide
    pkgs.colmena
    pkgs.restic
    pkgs.watchexec
    pkgs.jujutsu
    pkgs.btop
    pkgs.inetutils
    pkgs.lazyjj

    pkgs.bluetui
  ];
}
