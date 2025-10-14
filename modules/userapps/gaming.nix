{pkgs, ... }:

{
   
   home.packages = with pkgs; [
     lutris
     angband
     nethack
     wineWowPackages.unstableFull
     winetricks
     protonup-ng
     protontricks
   ];    
}
