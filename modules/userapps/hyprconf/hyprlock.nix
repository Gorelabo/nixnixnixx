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
         #User
         {
           monitor = "";
           text = $USER;
           color = "rgba(205,  214, 224, 0.80)";
           outline_thickness = 0;
           dots_size = "0.2";
           dots_spacing = "0.2";
           dots_center = true;
           font_size = 16;
           font_family = "JetBrainsMono Nerd Font";
           halign = "left";
           valign = "center";
         }
       ];
          
       #Ducks
         image = {
           monitor = "";
           path = "~/.config/hypr/image.pnp";
           border_size = 1;
           border_color = "rgba(137, 180, 250, .75)";
           size = 160;
           rounding = "-1";
           rotate = 0;
           reload_time = "-1";
           reload_cmd = "";
           position = "249, 25";
           halign = "left";
           valign = "center";
         };
         #User-Box
         shape = {
           monitor = "";
           size = "320, 55";
           color = "rgba(255, 255, 255, .2)";
           rounding = "-1";
           border_size = 0;
           border_color = "rgba(255, 255, 255, 1)";
           rotate = 0;
           xray = false;
           position = "170, -140";
           halign = "left";
           valign = "center";
         };
         #Input Field
         input-field = {
           monitor = "";
           size = "320, 55";
           outline_thickness = 0;
           dots_size = "0.2";
           dots_spacing = "0.2";
           dots_center = true;
           outer_color = "rgba(255, 255, 255, 0)";
           inner_color = "rgba(255, 255, 255, 0.1)";
           font_color = "rgb(205, 214, 214)";
           fade_on_empty = false;
           font_family = "JetBrainsMono Nerd Font";
           paceholder_text = "<i><span foreground='##ffffff99'>🔒 Enter Password</span></i>";
           hide_input = false;
           position = "170, -220";
           halign = "left";
           valign = "center";
         };
              
    };
  };
}  
