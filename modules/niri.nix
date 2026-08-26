{ inputs, pkgs, ... }:

{

  programs.niri = {
    enable = true;
  };

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  programs.dms-shell = {
    enable = false;
    systemd.enable = true;
    systemd.restartIfChanged = true;

#    enableCalendarEvents = false;
    
    #optional packages
    enableSystemMonitoring = true;
    enableDynamicTheming = true;
    enableAudioWavelength = true;
    enableClipboardPaste = true;
  };

  environment.systemPackages = with pkgs; [
    fuzzel
    xwayland-satellite
    polkit_gnome
  ];

  services.gnome.gnome-keyring.enable = true;

  systemd.user.services.xwayland-satellite = {
    description = "Xwayland satellite";
    after       = [ "niri.service" ];
    wantedBy    = [ "niri.service" ];
    serviceConfig = {
      Type = "notify";
      ExecStart    = "${pkgs.xwayland-satellite}/bin/xwayland-satellite";
      Restart      = "on-failure";
    };
  }; 
}
