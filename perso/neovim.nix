{pkgs, ...}: {
  programs.neovim = {
    enable = true;
    extraConfig = ''
      set number
      set cursorline
      set cursorcolumn
      set mouse=a
      colorscheme catppuccin-macchiato
    '';

    defaultEditor = true;

    plugins = with pkgs.vimPlugins; [
      yankring
      catppuccin-nvim
      vim-nix
      neogit
      barbar-nvim
      barbecue-nvim
      nvchad-ui
      {
        plugin = vim-startify;
        config = "let g:startify_change_to_vcs_root = 0";
      }
    ];
  };
}
