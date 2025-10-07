{ pkgs, config, ...}:

{
  services.hypridle.enable = true;
  services.hypridle.settings = {
    general = {
      lock_cmd = "pidof hyprlock || hyprlock";
      before_sleep_cmd = "loginctl lock-session";
      after_sleep_cmd = "hyprctl dispatch dpms on";
      ignore_dbus_inhibit = "false";
    };
   
    listener = [
      {
        timeout = 300;
        on-timeout = "pidof hyprlock && hyprctl dispatch dpms on";
        on-resume = "pidof hyprlock && hyprctl dpms on";
      }    
      {
        timeout = 600;
        on-timeout = "loginctl lock-session";
      }
      #Turn off Screen
      {
        timeout = 900;
        on-timeout = "hyprctl dispatch dpms off";
        on-resume = "hyprctl dispatch dpms on";
      }
    #Suspend
      {
        timeout = 3600;
        on-timeout = "systemctl suspend";
      }
    ];
  };
} 
