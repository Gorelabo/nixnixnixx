{ pkgs, config, ... }:

{
  programs.firefox = {
    enable = true;
    profiles = {
      "gorelab" = {
        id = 0;
        isDefault = true;
        settings = {
          "browser.startup.homepage" = "about:blank";
         };
      };
  };
}
       
# search.engines =     
