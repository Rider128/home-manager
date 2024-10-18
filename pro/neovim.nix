{pkgs, ...}: {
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
      yankring
      catppuccin-nvim
      vim-nix
      neogit
      barbar-nvim
      barbecue-nvim
      {
        plugin = vim-startify;
        config = "let g:startify_change_to_vcs_root = 0";
      }
    ];
  };
}
