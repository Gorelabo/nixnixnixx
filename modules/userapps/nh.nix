{ pkgs, config, ...}:

{

  programs.nh = {
    enable = true;
    osFlake = "/etc/nixos/";
    homeFlake = "/etc/nixos/";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 5";
    };
  };
}
