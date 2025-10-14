{ config, pkgs,  ... }:

{
 
  imports = [ 
  (import ./gaming.nix {inherit pkgs;})
  (import ./fish.nix {inherit config pkgs;})
  (import ./kitty.nix {inherit config pkgs;})
  (import ./firefox.nix {inherit config pkgs;})
  (import ./fastfetch.nix {inherit config pkgs;})
  (import ./nh.nix {inherit config pkgs;})
  (import ./hyprconf/hypridle.nix {inherit config pkgs;})
  (import ./hyprconf/hyprlock.nix {inherit config pkgs;})
  (import ./neovim.nix { inherit config pkgs; })
  ];

  #nixpkages.config.allowUnfree = true;
  
#  programs.firefox = {
#    enable = true;
#    ExtentionSettings = {
#      #uBlock
#      "uBlock0@raymondhill.net" = {
#        install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
#        installation_mode = "force_installed";
#      };
#      #RES
#      "jid1-xUfzOsOFlzSOXg@jetpack" = {
#        install_url = "https://addons.mozilla.org/firefox/downloads/file/4424459/reddit_enhancement_suite-5.24.8.xpi";
#        installation_mode = "force_installed";
#      };
#    };  
#  };
   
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
    protontricks
    protonup-ng
    wine
    winetricks
  ];  
  
  services.mpd-discord-rpc.enable = false;
}
