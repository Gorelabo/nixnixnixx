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
  };
}
