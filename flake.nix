{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
    niri.url = "github:sodiboo/niri-flake";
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
#        ./modules/hypr.nix
        ./modules/cli.nix #also some stuff for hypr to work, but undifferentatied in source dotfile, so fuck it  
        ./modules/portals.nix
        ./modules/amd.nix
        ./modules/fonts.nix
        ./modules/docker.nix
        ./modules/niri.nix
        {
          nixpkgs.overlays = [
            (final: prev: {
               mudlet = prev.mudlet.overrideAttrs (old: {
               version = "unstable-2026-06-05";
               src = final.fetchFromGitHub {
                 owner = "Mudlet";
                 repo = "Mudlet";
                 rev = "31cb6263016bfb09885e7a8f5a6ba002c4fc36ba";
                 fetchSubmodules = true;
                 hash = "sha256-sze6J/LmyrLyZRYnPEgEArJosBVUAd1TwrRRpz+S/sE=";
               };
             });
             openldap = prev.openldap.overrideAttrs {
               doCheck = false;
             };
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
           inputs.niri.overlays.niri
           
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
