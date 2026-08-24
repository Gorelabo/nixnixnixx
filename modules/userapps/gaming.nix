{pkgs, ... }:

{   
  home.packages = with pkgs; [
     lutris
     angband
     nethack
     sil-q
     brogue-ce
     winetricks
     protonup-qt
     protontricks
     basiliskii
     gamemode
     heroic
     mudlet
     (retroarch.withCores ( cores: with cores; [
        swanstation
        genesis-plus-gx
        mesen
        snes9x
     ]))
     lutris
   ];

}
