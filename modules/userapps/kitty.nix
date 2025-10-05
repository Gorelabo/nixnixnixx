{ pkgs, config, ... }:

{
   #kitty configuration, should replace dotfile
  programs.kitty = {
    enable = true;
    themeFile = "atelier-sulphurpool-dark";
    settings = {
      dynamic_background_opacity = true;
      enable_audio_bell = false;
      confirm_os_window_close = 0;
      #background_opacity = "0.9";
      #dynamic_background_opacity = "1";
      scrollback_lines = 2000;
      linux_display_server = "auto";
       wheel_scroll_min_lines = "1";
      window_padding_width = "4";
      cursor_trail = "1";
      selection_foreground = "none";
      selection_background = "none";
      foreground = "#dddddd";
      background = "#000000";
      cursor = "#dddddd";
    };
    
    font = {
      name = "FantasqueSansM Nerd Font Mono Bold";
      size = 14;
    };
  };
}
