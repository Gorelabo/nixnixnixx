{ pkgs }:

let
  appimagetar = pkgs.fetchurl {
    url = "https://www.mudlet.org/wp-content/files/Mudlet-4.20.1-linux-x64.AppImage.tar";
    hash = "sha256-fAftYt7wu1RbZQjjpiWU4h8BcAW8taQQyYzCiqvLOUg=";
  };    

in
  pkgs.appimageTools.wrapType2 {
    pname = "mudlet2";
    version = "4.20.1";
    src  = pkgs.runCommand "mudlet.AppImage" {} ''
      tar -xf ${appimagetar}
      cp Mudlet.AppImage $out
    '';
    extraPkgs = pkgs: with pkgs; [
      lua5_1
    ];
    extraBwrapArgs = [
      "--cap-drop" "cap_sys_nice"
    ];
}
