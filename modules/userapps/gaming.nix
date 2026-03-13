{pkgs, ... }:

{   
  home.packages = with pkgs; [
     lutris
     angband
     nethack
     #wineWow64Packages.unstableFull
     winetricks
     protonup-ng
     protontricks
     basiliskii
     gamemode
     bottles
#     awakened
     mudlet
   ];
    
}
