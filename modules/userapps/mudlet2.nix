{ pkgs }:

pkgs.appimageTools.wrapType2 {
  name = "mudlet2";
  src  = ~/Downloads/Mudlet.AppImage
  extraPkgs = pkgs: with pkgs; [ ];
}
