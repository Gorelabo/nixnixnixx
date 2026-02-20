{ pkgs, config, ...}:

{

  programs.nh = {
    enable = true;
    osFlake = "/home/gorelab/flake";
    homeFlake = "/home/gorelab/flake";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 5";
    };
  };
}
