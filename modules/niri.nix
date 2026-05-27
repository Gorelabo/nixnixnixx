{ pkgs, ... }:

{

  programs.niri.enable = true;

  programs.uwsm = {
    enable = true;
    waylandCompositors.niri = {
      prettyName = "niri";
      comment = "Niri and UWSM";
      binPath = "/run/current-system/sw/bin/niri";
    };
  };

  programs.dms-shell = {
    enable = true;
    systemd.enable = true;
    systemd.restartIfChanged = true;
    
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

  systemd.user.services.polking-gnome-authentication-agent-1 = {
    description = "polkit-gnome";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      TimeoutStopSec = 10;
    };
  }; 
}
