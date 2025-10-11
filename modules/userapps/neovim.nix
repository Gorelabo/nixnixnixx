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
    require('lspconfig').rust_analyzer.setup{}
    require('lspconfig').nixd.setup{}
    EOF
  '';
  };
}
