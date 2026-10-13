# Install the language servers declared in ./lsp-servers.nix so they are on
# PATH. Neovim (nvf) bundles its own copies for the editor, while this makes
# the same servers available to opencode and any other tool that shells out.
{ pkgs, lib, ... }:
let
        servers = import ./lsp-servers.nix { inherit pkgs; };
in
{
        home.packages = lib.unique (lib.mapAttrsToList (_: server: server.package) servers);
}
