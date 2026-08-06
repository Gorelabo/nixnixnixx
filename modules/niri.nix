{ inputs, pkgs, ... }:

{

#  imports = [ inputs.niri.nixosModules.niri ];  
  programs.niri = {
#    package = pkgs.niri-unstable;
    enable = true;
  };
 
  programs.dms-shell = {
    enable = true;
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
#    pkgs.xwayland-satellite-unstable
    xwayland-satellite
    polkit_gnome
  ];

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
