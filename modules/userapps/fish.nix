{ pkgs, config, ... }:

{
  programs.fish = {
    enable = true;
      interactiveShellInit = ''
        set -g __done_min_comand duration 3000
        starship init fish | source
        function fish_greeting
          fastfetch
        end
        functions -e __done_notify
        function __done_notify
          set -l duration $argv[1]
          set -l title "$duration"
          command -sq notify-send; and notify-send "Command Done" "$duration"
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
