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
      specialArgs = { inherit inputs; };
      #various configuration files, split up for this
      modules = [
        ./configuration.nix
        ./modules/cli.nix #Generalized nice to have things, mostly focused on cli things, with some utilities
        ./modules/portals.nix
        ./modules/amd.nix
        ./modules/fonts.nix
        ./modules/docker.nix
        ./modules/niri.nix
        ./modules/adguard.nix
        ./modules/sunshine.nix
        {
          nixpkgs.overlays = [
            (final: prev: {
               mudlet = prev.mudlet.overrideAttrs (old: {
               version = "unstable-2026-08-28";
               src = final.fetchFromGitHub {
                 owner = "Mudlet";
                 repo = "Mudlet";
                 rev = "577f4188a9b85588668407f0f5953c3684746dbe";
                 fetchSubmodules = true;
                 hash = "sha256-YppUEKSzPsaCnnhFri3+Af0D+5pouT3YDaeh/0le+7Q=";
               };
             });
            })
          ];
         }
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
