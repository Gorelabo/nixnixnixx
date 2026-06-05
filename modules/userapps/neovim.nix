{ pkgs, ... }:

{

  programs.neovim = {
    enable = true;
    withRuby = false;
    withPython3 = false;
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
