{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    #home manager stuff
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };  
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    #hostname
    nixosConfigurations =  {
      Sedenya = nixpkgs.lib.nixosSystem {
      #various configuration files, split up for this
      modules = [
        ./configuration.nix
        ./modules/hypr.nix
        ./modules/cli.nix #also some stuff for hypr to work, but undifferentatied in source dotfile, so fuck it  
        ./modules/portals.nix
        ./modules/amd.nix
        ./modules/fonts.nix
        ./modules/userapps/firefox.nix
#        ./modules/theme.nix
        #Enabling home-manager and basic configuration
         home-manager.nixosModules.home-manager 
         {
           home-manager.useGlobalPkgs = true;
           home-manager.useUserPackages  = true;
           home-manager.users.gorelab = import ./home.nix;
         }
      ];
     };
    };
  };
}
