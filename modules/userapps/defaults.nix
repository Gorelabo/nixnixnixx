{ config, pkgs,  ... }:

{
 
  imports = [ 
  (import ./gaming.nix {inherit pkgs;})
  (import ./fish.nix {inherit config pkgs;})
  (import ./kitty.nix {inherit config pkgs;})
  (import ./fastfetch.nix {inherit config pkgs;})
  (import ./nh.nix {inherit config pkgs;})
  (import ./wine.nix { inherit config pkgs; })
  (import ./firefox.nix { inherit config pkgs; })
  ];

   

   home.packages = with pkgs; [
    discord
    spotify
    starship
    gparted
    gimp
    neovim
    nil
    nixfmt
    gopls
    rust-analyzer
    clippy
    isync
    msmtp
    cmake
    libtool
    libvterm
    mu
    emacs
    emacsPackages.mu4e
    vlc
   ];
}
