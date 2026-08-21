{ pkgs, config, ... }:

{

  
  programs.thunar.enable = true;

  environment.systemPackages = with pkgs; [
    kdePackages.kblocks
    ags
    adwaita-icon-theme
    gnome-themes-extra
    grim
    ncdu
    curl
    btrfs-progs
    btop
    cmatrix
    dua
    lm_sensors
    duf
    cmake
    cpufrequtils
    gcc
    git
    cava
    dysk
    crawl
    crawlTiles
    cargo
    clang
    cowsay
    cliphist
    eog
    eza
    findutils
    figlet
    ffmpeg
    fd
    feh
    file-roller
    fortune
    glib
    gsettings-qt
    gnumake
    #grimblast
    macchina
    hydra-check
    inxi
    killall
    kdePackages.qtbase
    kdePackages.qt6ct
    kdePackages.qtwayland
    kdePackages.qtstyleplugin-kvantum
    keyd
    lazydocker
    libappindicator
    libnotify
    #libsForQT5.qtstyleplugin-kvantum
    #libsForQT5.qt5ct
    openssl
    pciutils
    networkmanagerapplet
    nix-tree
    nix-prefetch
    nix-update
    pamixer
    pavucontrol
    playerctl
    kdePackages.polkit-kde-agent-1
    rofi
    proton-vpn-cli
    rbenv
    ruby
    sbctl
    slurp
    swappy
    swaynotificationcenter
    awww
    unzip
    wallust
    wdisplays
    wl-clipboard
    wlr-randr
    wlogout
    wget
    xarchiver
    yad
    yazi
    yt-dlp
    caligula
    atop
    gdu
    gping
    htop
    hyfetch
    ipfetch
    lsd
    pfetch
    ripgrep
    socat
    ugrep
    unrar
    cpufetch
    cpuid
    cpu-x
    smartmontools
    man-pages
    man-pages-posix
    nix-prefetch-github
    bc
    jq
    hwinfo
    fzf
    p7zip
    xev
    xdotool
    xrandr
    mesa
    nwg-displays
    nwg-look
    waybar
    waypaper
    hyprland-qt-support
#    exo
    mousepad
    thunar-archive-plugin
    thunar-volman
    tumbler
  ];



  documentation.dev.enable = true;
}   


