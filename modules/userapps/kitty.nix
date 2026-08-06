{ pkgs, config, ... }:

{
   #kitty configuration, should replace dotfile
  programs.kitty = {
    enable = true;
    themeFile = "atelier-sulphurpool-dark";
    settings = {
      #Window Configuration
 window_padding_width = 12;
      background_opacity =  1.0;
      baground_blur = 32;
      hide_window_decorations = true;
      #Cursor Configuration
      cursor_shape = "block";
      cursor_blink_interval = 1;
      scrollback_lines = 3000;
      #Terminal Features
      copy_on_select = false;
      strip_trailing_spaces = "smart";
      linux_display_server = "auto";
      wheel_scroll_min_lines = "1";
      tab_bar_edge = "top";
      tab_bar_style =  "powerline";
      tab_powerline_style = "slanted";
      tab_bar_align = "left";
      tab_bar_min_tabs = 2;
      tab_activity_symbol = " ● ";
      background = "#222436";
    };


    keybindings  = {
      "ctrl+shift+n" = "new_window";
      "ctrl+t" = "new_tab";
      "ctrl+plus" = "change_font_size all +1.0";
      "ctrl+minus" = "change_font_size all -1.0";
      "ctrl+0" = "change_font_size all 0";
     };

    
    font = {
      name = "FantasqueSansM Nerd Font Mono Bold";
      size = 14;
    };
  };
}
