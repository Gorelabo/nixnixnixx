{pkgs, ... }:

{
   
   home.packages = with pkgs; [
     lutris
     angband
     nethack
     wineWow64Packages.full
     winetricks
     protonup-ng
     protontricks
   ];    
}
