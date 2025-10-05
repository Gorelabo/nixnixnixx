{ pkgs, config, ... }:

{
  programs.fish = {
    enable = true;
      interactiveShellInit = ''
        starship init fish | source
        function fish_greeting
          fastfetch
        end
        functions."done_notify" = ''
          function done_notify -- on-event fish_postexec
            if test $CMD_DURATION -ge 1000
             set -l seconds (math $CMD_DURATION / 1000)
             set -l minutes (math -s0 "$seconds  / 60")
             set -l seconds (math "$seconds % / 60")
             if test $minutes -gt 0
               echo "$minutes"m" "$seconds"s"
             else 
               echo "$seconds"s"
             end
          end
         end 
        ''; 
    plugins = [
      {
        name = "done";
        src = pkgs.fishPlugins.done.src;
      }
    ];
    shellAliases = { 
      ls = "eza -al --color=always --group-directories-first --icons";
      la = "eza -a --color=always --group-directories-first --icons";
      ll = "eza -l --color=always --group-directories-first --icons";
      lt = "eza -aT --color=always --group-directories-first --icons";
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
