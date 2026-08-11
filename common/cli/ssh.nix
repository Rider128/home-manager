{ pkgs, ... }:
{
  programs.ssh = {
    enable = true;

    extraConfig = ''
      AddKeysToAgent yes
      SetEnv TERM=xterm-256color
      SendEnv COLORTERM TERM_PROGRAM TERM_PROGRAM_VERSION
    '';

    matchBlocks = {
      "192.168.10.63" = {
        hostname = "192.168.10.63";
        user = "root";
        forwardAgent = true;
      };

      "192.168.66.4" = {
        hostname = "192.168.66.4";
        user = "matthieu";
        forwardAgent = true;
      };

      "builder" = {
        hostname = "192.168.10.35";
        user = "nixremote";
        identityFile = "~/.ssh/builder_key";
      };

      "opal" = {
        hostname = "vps-af30679b.vps.ovh.net";
        user = "matthieu";
      };

      "onyx" = {
        hostname = "100.97.11.195";
        user = "almalinux";
      };

      "emeraude" = {
        hostname = "100.97.200.212";
        user = "rider";
      };

      "switch" = {
        hostname = "192.168.10.1";
        user = "admin";
        extraOptions = {
          KexAlgorithms = "diffie-hellman-group1-sha1";
          Ciphers = "3des-cbc";
          HostKeyAlgorithms = "+ssh-rsa";
        };
      };

      "pearl" = {
        hostname = "100.97.62.213";
        user = "nixos";
      };

      "grenat" = {
        hostname = "100.97.174.99";
        user = "nixos";
      };

      "amethyst" = {
        hostname = "100.97.49.158";
        user = "nixos";
      };

      "cornaline" = {
        hostname = "192.168.10.29";
        user = "matthieu";
      };

      "203.0.113.226" = {
        extraOptions = {
          KexAlgorithms = "diffie-hellman-group1-sha1";
          Ciphers = "3des-cbc";
          HostKeyAlgorithms = "+ssh-rsa";
        };
      };
    };
  };
}
