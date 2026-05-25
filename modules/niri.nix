{ pkgs, ... }:

{

  programs.niri.enable = true;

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

  enviroment.systemPackages = with pkgs; [
    fuzzel
  ];
}
