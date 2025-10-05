{ pkgs, config, ... }:

{
  programs.fish = {
    enable = true;
      interactiveShellInit = ''
        starship init fish | source
        function fish_greeting
          fastfetch
        end
        ''; 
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

     };  
   };
}
