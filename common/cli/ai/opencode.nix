# opencode is managed through Home Manager's programs.opencode module.
#
# Language servers come from ../../lsp-servers.nix (the same list used for
# Neovim). They are added to opencode's PATH and wired into `settings.lsp`, so
# opencode never has to download its own copies: OPENCODE_DISABLE_LSP_DOWNLOAD
# makes missing built-ins a no-op instead of an install.
{
  pkgs,
  lib,
  ...
}:
let
  servers = import ../lsp-servers.nix { inherit pkgs; };

  # opencode's LSP config: one entry per server, mirroring opencode's schema.
  lsp = lib.mapAttrs (_: server: {
    command = [ (lib.getExe' server.package server.exe) ] ++ server.args;
    inherit (server) extensions;
  }) servers;

  # opencode starts from its full built-in server list and only removes the
  # ids explicitly marked `disabled`. We therefore disable every built-in that
  # is not in our registry, so opencode exposes exactly the same set of
  # servers as Neovim (nothing is silently added or auto-downloaded).
  builtinIds = [
    "astro"
    "bash"
    "biome"
    "clangd"
    "clojure-lsp"
    "csharp"
    "dart"
    "deno"
    "dockerfile"
    "elixir-ls"
    "eslint"
    "fsharp"
    "gleam"
    "gopls"
    "haskell-language-server"
    "jdtls"
    "julials"
    "kotlin-ls"
    "lua-ls"
    "nixd"
    "ocaml-lsp"
    "oxlint"
    "prisma"
    "pyright"
    "razor"
    "ruby-lsp"
    "rust"
    "sourcekit-lsp"
    "svelte"
    "terraform"
    "texlab"
    "tinymist"
    "ty"
    "typescript"
    "vue"
    "yaml-ls"
    "zls"
  ];

  disabledIds = builtins.filter (id: !(builtins.hasAttr id servers)) builtinIds;

  extraPackages = lib.unique (lib.mapAttrsToList (_: server: server.package) servers);
in
{
  programs.opencode = {
    enable = true;

    # Make the language servers available to opencode.
    inherit extraPackages;

    settings = {
      autoupdate = false;
      lsp =
        lsp
        // lib.genAttrs disabledIds (_: {
          disabled = true;
        });

      # Existing MCP server from the previous config, kept as-is for now.
      mcp.kubernetes = {
        type = "local";
        command = [
          "npx"
          "-y"
          "@modelcontextprotocol/server-kubernetes"
        ];
      };
    };
  };

  # Never download language servers, and never self-update: both are managed
  # by Nix.
  home.sessionVariables = {
    OPENCODE_DISABLE_LSP_DOWNLOAD = "1";
    OPENCODE_DISABLE_AUTOUPDATE = "1";
  };
}
