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
     heroic
     kdePackages.kdegames
     (retroarch.withCores ( cores: with cores; [
        swanstation
        genesis-plus-gx
        mesen
        snes9x
     ]))
#     awakened
#     mudlet
   ];
    
}
