{ pkgs, ... }:

{

  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      experimental = true;
      default-address-pools = [
        {
	  base = "172.30.0.0/16";
	  size = 24;
	}
      ];
    };
  };
  
  #Ensuring podman is enabled for  distrobox
  virtualisation.podman = {
    enable = true;
  };
 
 #Actually enabling distrobox
 environment.systemPackages = [ pkgs.distrobox];

}
