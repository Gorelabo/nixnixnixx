{ pkgs, config, ... }:

{
  programs.fish = {
    enable = true;
    xdg.configField."fish/config.fish".source = ../../done.fish;
      shellInit = ''
        set -U __done_min_cmd_duration 30000
      '';
      interactiveShellInit = ''
        starship init fish | source
          function fish_greeting
            fastfetch
        end
      '';
    plugins = [
      {
        name = "done";
        src = pkgs.fishPlugins.done.src;
      }  
      {	
	name = "pure";
        src = pkgs.fishPlugins.pure.src;
      }
    ]; 
    shellAliases = { 
      ls = "eza -al --color=always --group-directories-first --icons=auto";
      la = "eza -a --color=always --group-directories-first --icons=auto";
      ll = "eza -l --color=always --group-directories-first --icons=auto";
      lt = "eza -aT --color=always --group-directories-first --icons=auto";
      "l." = "eza -a | grep -e '^\.'";
      tarnow = "tar -acf";
      untar = "tar -txvf";
      wget = "wget -c";
      psmem ="'ps auxf | sort -nr -k 4'";
      psmem10 = "'ps auxf | sort -nr -k 4 | head -10'";
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      "....." = "cd ../../../..";
      "......" = "cd ../../../../..";
      dir =  "dir --color=auto";
      vdir = "vdir --color=auto";
      grep = "grep --color=auto";
      fgrep = "fgrep --color=auto";
      egrep = "egrep --color=auto";
      hw = "hwinfo --short";  
     };  
   };
}
