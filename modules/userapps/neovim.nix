{ pkgs, ... }:

{

  programs.neovim = {
    enable = true;
    programs.neovim.extraPacakges = with pkgs [
      rust-analyzer
    ];
  };
}
