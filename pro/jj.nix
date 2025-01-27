{pkgs, ...}: {
  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = "Matthieu Daniel-Thomas";
        email = "matthieu.daniel-thomas@cea.fr";
      };
      operation = {
        username = "md271228";
        hostname = "is247477";
      };
      ui.default-command = "log";
    };
  };
}
