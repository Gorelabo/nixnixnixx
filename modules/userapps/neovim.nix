{ pkgs, ... }:

{

  programs.neovim = {
    enable = true;
    extraPackages = with pkgs; [
      rust-analyzer
      nixd
    ];
    plugins = with pkgs; [
      vimPlugins.nvim-lspconfig
    ];
  extraConfig = ''
    lua << EOF
    local lspconfig = require("lspconfig")
    lspconfig.rust_analyzer.setup({})
    lspconfig.nixd.setup({})
    EOF
  '';
  };
}
