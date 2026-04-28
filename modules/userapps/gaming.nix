{pkgs, ... }:

{   
  home.packages = with pkgs; [
     lutris
     angband
     nethack
     sil
     #wineWow64Packages.unstableFull
     winetricks
     protonup-ng
     protontricks
     basiliskii
     gamemode
     bottles
     libretro.swanstation
#     awakened
#     mudlet
   ];
    
}
