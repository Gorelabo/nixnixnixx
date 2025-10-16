{config, pkgs, ...}:

{
 
   imports = [
     (import ./modules/userapps/defaults.nix {inherit config pkgs;})
   ];
 
   home.username = "gorelab";
   home.homeDirectory = "/home/gorelab";
   home.sessionPath  = [ "/home/gorelab/.cargo/bin" ];
     
#   home.shell = pkgs.fish;

   #Basic compatibility thing for home manager updates and such
   home.stateVersion = "25.05";

}
