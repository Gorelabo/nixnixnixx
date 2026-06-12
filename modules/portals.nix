{
  pkgs,
  config,
  ...
}:

{

  # Extra Portal Configuration
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-wlr
      #pkgs.xdg-desktop-portal
    ];
    xdgOpenUsePortal = true;
    configPackages = [config.programs.niri.package];
    config.niri = { 
      default = [
        "gnome"
        "gtk"
      ];
    "org.freedesktop.impl.portal.OpenURI" = "gtk";
    "org.freedesktop.impl.portal.FileChooser" = "gtk";
    "org.freedesktop.impl.portal.Print" = "gtk";
  };
 };

}
