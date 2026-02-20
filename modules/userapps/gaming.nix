{pkgs, ... }:

{
   
   home.packages = with pkgs; [
     lutris
     angband
     nethack
     wineWow64Packages.stableFull
     winetricks
     protonup-ng
     protontricks
   ];    
}
