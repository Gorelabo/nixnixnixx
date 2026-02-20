{pkgs, ... }:

{
   
   home.packages = with pkgs; [
     lutris
     angband
     nethack
     wineWow64Packages.unstableFull
     winetricks
     protonup-ng
     protontricks
   ];

  environment.sessionVariables = {
    WINE_BIN = "${pkgs.wineWow64Packages.unstableFull}/bin/wine64";
    WINESERVER_BIN = "${pkgs.wineWow64Packages.unstableFull}/bin/wineserver";
  };    
}
