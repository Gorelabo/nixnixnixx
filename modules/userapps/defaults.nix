{ config, pkgs,  ... }:

{
 
  imports = [ 
  (import ./gaming.nix {inherit pkgs;})
  (import ./fish.nix {inherit config pkgs;})
  (import ./kitty.nix {inherit config pkgs;})
  (import ./fastfetch.nix {inherit config pkgs;})
  (import ./nh.nix {inherit config pkgs;})
  (import ./hyprconf/hypridle.nix {inherit config pkgs;})
  (import ./hyprconf/hyprlock.nix {inherit config pkgs;})
  (import ./neovim.nix { inherit config pkgs; })
  (import ./wine.nix { inherit config pkgs; })

  ];

  #nixpkages.config.allowUnfree = true;
   

   home.packages = with pkgs; [
    discord
    spotify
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
