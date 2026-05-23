{ config, pkgs,  ... }:

{
 
  imports = [ 
  (import ./gaming.nix {inherit pkgs;})
  (import ./fish.nix {inherit config pkgs;})
  (import ./kitty.nix {inherit config pkgs;})
#  (import ./firefox.nix {inherit config pkgs;})
  (import ./fastfetch.nix {inherit config pkgs;})
  (import ./nh.nix {inherit config pkgs;})
  (import ./hyprconf/hypridle.nix {inherit config pkgs;})
  (import ./hyprconf/hyprlock.nix {inherit config pkgs;})
  (import ./neovim.nix { inherit config pkgs; })
  (import ./wine.nix { inherit config pkgs; })
#  (import ./mudlet2.nix { inherit pkgs; })
  ];

  #nixpkages.config.allowUnfree = true;
   
#   programs.waybar.enable = true;
#   xdg.configFile."waybar/config.jsonc".source = /.config/waybar/config;
   home.packages = with pkgs; [
    discord
    spotify
#    mudlet
    starship
    clippy
    rustc
    vscode
    rust-analyzer
    nixd
    firefox
    gparted
  ];
  
 
  
}
