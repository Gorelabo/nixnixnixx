{pkgs, ... }:

{   
  home.packages = with pkgs; [
     lutris
     angband
     nethack
     sil
     #wineWow64Packages.unstableFull
     winetricks
     protonup-qt
     protontricks
     basiliskii
     gamemode
#     bottles
     heroic
     mudlet
     (retroarch.withCores ( cores: with cores; [
        swanstation
        genesis-plus-gx
        mesen
        snes9x
     ]))
#     awakened
   ];

}
