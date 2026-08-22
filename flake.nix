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
        ./modules/cli.nix #also some stuff for hypr to work, but undifferentatied in source dotfile, so fuck it  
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
               version = "unstable-2026-06-05";
               src = final.fetchFromGitHub {
                 owner = "Mudlet";
                 repo = "Mudlet";
                 rev = "12f5d8101545d765d905aa0cce3fe87551dbcf50";
                 fetchSubmodules = true;
                 hash = "sha256-5QtgnIdFRF9oKvfkbnsAW4LsuFnEOcMbFZwwL8vIE+o";
               };
             });
             lutris-unwrapped = prev.lutris-unwrapped.overrideAttrs (old: rec {
               version = "0.5.22";
               src = prev.fetchFromGitHub {
                 owner = "lutris";
                 repo = "lutris";
                 rev = "v${version}";
                 hash = "sha256-4mNknvfJQJEPZjQoNdKLQcW4CI93D6BUDPj8LtD940A=";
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
