{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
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
        ./modules/hypr.nix
        ./modules/cli.nix #also some stuff for hypr to work, but undifferentatied in source dotfile, so fuck it  
        ./modules/portals.nix
        ./modules/amd.nix
        ./modules/fonts.nix
        ./modules/docker.nix
        ./modules/niri.nix
        {
          nixpkgs.overlays = [
            (final: prev: {
               qt-tags-widget = final.callPackage ./modules/userapps/mudlet/qtagedit.nix {
                 inherit (final.qt6) qtbase;
               };
              # mudlet = prev.callPackage ./modules/userapps/mudlet/mudlet.nix {
              #   inherit (final) qt-tags-widget;
              # };
               openldap = prev.openldap.overrideAttrs {
                 doCheck = false;
               };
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
