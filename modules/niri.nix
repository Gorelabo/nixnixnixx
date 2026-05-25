{ pkgs, ... }

{

  programs.niri.enable = true;

  programs.dms-shell = {
    enable = true;
    systemd.enable = true;
    systemd.restartIfChanged = true;
    
    #optional packages
    enableSystemMonitoring = true;
    enableDynamicThemeing = true;
    enableAudioWavelength = true;
    enableClipboardPaste = true;
   
  };
}
