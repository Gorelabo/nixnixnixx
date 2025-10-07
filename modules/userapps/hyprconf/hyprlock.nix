{ pkgs, config, ... }:

{

  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        grace = 1;
        fractional_scaling = 2;
         immediate_render = true;
     };

       background = {
         monitor = "";
         path = "~/.config/hypr/wallpaper_effects/.wallpaper_current";  
         blur_size = 3;
         blur_passes = 2;
         contrast = "1.3000";
         brightness = "0.8000";
         vibrancy = "0.2100";
         vibrancy_darkness = "0.0";
       };
     
       #Greetings
       labels = [
         {
           monitor = "";
           text = "We are all Us";
           color = "rgba(205, 214, 224, .74)";
           font_size = 55;
           font_family = "JetBrainsMono Nerd Font"; 
           position = "165, 320";
           halign = "left";
           valign = "center";
         }
         #Hours/Minutes
         {
           monitor = "";
           text = "cmd[update:1000] echo '<span>$(date  $'%I:%M')</span'";
           color = "rgba(205, 214, 224,, .75)";
           font_size = 40;
           font_family = "JetBrainsMono Nerd Font";
           position = "255, 240";
           halign = "left";
           valign = "center";  
         }
         #Date
         {
           monitor = "";
           text = text = "cmd[update:1000] echo '$(date +'%M')'";
           font_size  = 20;
           text_align = "left";
           font_family = "JetBrainsMono Nerd Font";
           position = "180, 175";
           halign = "left";
           valign = "center";
         }

       ];
    };
  };
}  
