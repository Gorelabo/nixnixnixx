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
    
    policies = {
      DisableTelemetry = true;
      DisableFireFoxxStuudies = true;
      EnableTrackingProtection = {
        Value = true;
        Cryptomining = true;
        Fingerprinting = true;
    };
    DisableFirefoxAccounts = false;
    DisplayBookmarksTool = "newtab";
    DisplayMenuBar = "default-off";
    SearchBar = "unified";
    
      ExtensionSettings = {      
        "*".installation_mode = "blocked"; #only allowed declared extentions to install, pain in the ass, but more pure
        #Adblock
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
       #reddit
        "jid1-xUfzOsOFlzSOXg@jetpack" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/file/4424459/reddit_enhancement_suite-5.24.8.xpi";
          installation_mode = "force_installed";
        };
      };
    };
    
   
    Preferences = {
      browser.contentblocking.catagory = "standard";
      broswer.search.region = "US";
    };
         
  };
}
       

