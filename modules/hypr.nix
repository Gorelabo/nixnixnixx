{ pkgs, inputs, host, ... }:

{
  programs = {
    hyprland = {
      enable = true;
      withUWSM = false;
      portalPackage = pkgs.xdg-desktop-portal-hyprland;
      xwayland.enable = true;
    };
    waybar.enable = true;
    hyprlock.enable = true;
    dconf.enable = true;
    seahorse.enable = true;
    fuse.userAllowOther = true;
    mtr.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
 
    thunar.enable = true;
#    thunar.plugins = with pkgs.xfce; [
#      exo
#      mousepad
#      thunar-archive-plugin
#      thunar-volman
#      tumbler
#     ];
  };

  environment.systemPackages = with pkgs; [
    hypridle
    hyprpolkitagent
    pyprland
    hyprlang
    hyprshot
    hyprcursor
    mesa
    nwg-displays
    nwg-look
    waypaper
    hyprland-qt-support
#    exo
    mousepad
    thunar-archive-plugin
    thunar-volman
    tumbler
  ];
}
    
