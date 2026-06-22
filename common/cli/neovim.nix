{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    extraConfig = ''
      set number
      set relativenumber
      set cursorline
      set cursorcolumn
      set mouse=a
      colorscheme catppuccin-macchiato
    '';

    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
    ];
  };
}
