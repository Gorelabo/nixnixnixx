{ pkgs, config, ... }:

{


  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableFishIntegration = true;
  };

  programs.fish = {
    enable = true;
      shellInit = ''
        set -U __done_min_cmd_duration 30000
      '';
      interactiveShellInit = 
      ''
        starship init fish | source
          function fish_greeting
            fastfetch
        end
        if [ "$fish_key_bindings" = fish_vi_keybindings ]
          bind -Minsert ! __history_previous_comand
          bind -Minsert '$' __history_previous_command_arguments
        else
          bind ! __history_previous_command
          bind '$' __history_previous_command_arguments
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
      emacs = "emacs -nw";
     };
    functions = {
      __history_previous_command = ''
        switch (commandline -t)
          case "!"
            commandline -t $history[1]
            commandline -f repaint
          case "*"
            commandline -i !
      end
      '';

      __history_previous_command_arguments = ''
        switch (commandline -t)
          case "!"
              commandline -t ""
              commandline -f history-token-search-backward
          case "*"
            commandline -i '$'
        end
      '';
    };
  };
}
