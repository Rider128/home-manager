{
  pkgs,
  config,
  lib,
  ...
}:
{
  #Vscode
  programs.vscode = {
    enable = false;
    #package = pkgs.vscode;

    # extensions = with pkgs.vscode-extensions; [
    #   yzhang.markdown-all-in-one
    #   github.copilot
    #   kamadorueda.alejandra
    #   ms-vscode.cpptools
    #   ms-dotnettools.csharp
    #   ms-vscode-remote.remote-containers
    #   ms-azuretools.vscode-docker
    #   dracula-theme.theme-dracula
    #   eamodio.gitlens
    #   ms-python.isort
    #   ms-toolsai.jupyter
    #   ms-toolsai.vscode-jupyter-cell-tags
    #   ms-toolsai.jupyter-keymap
    #   ms-toolsai.jupyter-renderers
    #   ms-toolsai.vscode-jupyter-slideshow
    #   ms-vsliveshare.vsliveshare
    #   sumneko.lua
    #   ms-vscode.powershell
    #   esbenp.prettier-vscode
    #   ms-python.vscode-pylance
    #   ms-python.python
    #   ms-vscode-remote.remote-ssh
    #   redhat.vscode-yaml
    #   aaron-bond.better-comments
    #   grapecity.gc-excelviewer
    #   gruntfuggly.todo-tree
    #   catppuccin.catppuccin-vsc-icons
    #   mechatroner.rainbow-csv
    #   oderwat.indent-rainbow
    #   bbenoist.nix
    #   jnoortheen.nix-ide
    #   charliermarsh.ruff
    #   Gruntfuggly.todo-tree
    # ];
  };
}
