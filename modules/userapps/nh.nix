{ pkgs, config, ...}:

{

  programs.nh = {
    enable = true;
    osFlake = "/etc/nixos/flake.nix";
    homeFlake = "/etc/nixos/flake.nix";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 5";
    };
  };
}
