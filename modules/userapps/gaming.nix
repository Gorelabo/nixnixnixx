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
     (retroarch.withCores ( cores: with cores; [
        swanstation
     ]))
#     awakened
#     mudlet
   ];
    
}
