{ pkgs, config, ...}:

{

  programs.nh = {
    enable = true;
    osFlake = "~/flake";
    homeFlake = "~/flake";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 5";
    };
  };
}
