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
   
   let
     winePkg = pkgs.wineWow64Packages.unstableFull;
     wineSymlink = pkgs.runCommand "wine-symlink" {
     nativeBuildInputs = [ pkgs.makeWrapper ];
     } ''
       mkdir -p $out/bin
       ln -s ${winePkg}/bin/wine $out/bin/wine64
     '';
     in
     {
       home.packages = with pkgs; [
         winePkg
         wineSymlink
       ];
     }

    
}
