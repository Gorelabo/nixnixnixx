{ pkgs, ... };

{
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
