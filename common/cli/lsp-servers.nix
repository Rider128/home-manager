{ pkgs }:
{
  nixd = {
    package = pkgs.nixd;
    exe = "nixd";
    args = [ ];
    extensions = [ ".nix" ];
  };

  bash = {
    package = pkgs.bash-language-server;
    exe = "bash-language-server";
    args = [ "start" ];
    extensions = [
      ".sh"
      ".bash"
      ".zsh"
      ".ksh"
    ];
  };

  clangd = {
    package = pkgs.clang-tools;
    exe = "clangd";
    args = [ ];
    extensions = [
      ".c"
      ".h"
      ".cpp"
      ".hpp"
      ".cc"
      ".hh"
      ".cxx"
      ".hxx"
    ];
  };

  typescript = {
    package = pkgs.typescript-language-server;
    exe = "typescript-language-server";
    args = [ "--stdio" ];
    extensions = [
      ".ts"
      ".tsx"
      ".js"
      ".jsx"
      ".mjs"
      ".cjs"
      ".mts"
      ".cts"
    ];
  };

  # HTML/CSS are not built into opencode, so they get their own ids.
  # nvf uses superhtml for HTML, so we match it here.
  html = {
    package = pkgs.superhtml;
    exe = "superhtml";
    args = [ "lsp" ];
    extensions = [
      ".html"
      ".htm"
    ];
  };

  css = {
    package = pkgs.vscode-langservers-extracted;
    exe = "vscode-css-language-server";
    args = [ "--stdio" ];
    extensions = [
      ".css"
      ".scss"
      ".less"
    ];
  };

  jdtls = {
    package = pkgs.jdt-language-server;
    exe = "jdtls";
    args = [ ];
    extensions = [ ".java" ];
  };

  kotlin-ls = {
    package = pkgs.kotlin-language-server;
    exe = "kotlin-language-server";
    args = [ ];
    extensions = [
      ".kt"
      ".kts"
    ];
  };

  gopls = {
    package = pkgs.gopls;
    exe = "gopls";
    args = [ ];
    extensions = [ ".go" ];
  };

  lua-ls = {
    package = pkgs.lua-language-server;
    exe = "lua-language-server";
    args = [ ];
    extensions = [ ".lua" ];
  };

  zls = {
    package = pkgs.zls;
    exe = "zls";
    args = [ ];
    extensions = [
      ".zig"
      ".zon"
    ];
  };

  # Neovim (nvf) uses basedpyright; opencode's built-in Python server is keyed
  # "pyright", so we override it to run basedpyright as well.
  pyright = {
    package = pkgs.basedpyright;
    exe = "basedpyright-langserver";
    args = [ "--stdio" ];
    extensions = [
      ".py"
      ".pyi"
    ];
  };

  tinymist = {
    package = pkgs.tinymist;
    exe = "tinymist";
    args = [ ];
    extensions = [
      ".typ"
      ".typc"
    ];
  };

  rust = {
    package = pkgs.rust-analyzer;
    exe = "rust-analyzer";
    args = [ ];
    extensions = [ ".rs" ];
  };

  # nvf uses tofu-ls (opentofu) for both Terraform and HCL.
  terraform = {
    package = pkgs.tofu-ls;
    exe = "tofu-ls";
    args = [ "serve" ];
    extensions = [
      ".tf"
      ".tfvars"
      ".hcl"
    ];
  };
}
