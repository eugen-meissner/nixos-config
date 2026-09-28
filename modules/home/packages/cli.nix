{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Better core utils
    bat                               # cat replacement
    duf                               # disk information
    fd                                # find replacement
    gping                             # ping with a graph
    hexyl                             # hex viewer
    man-pages                         # extra man pages
    ncdu                              # disk space
    ripgrep                           # grep replacement
    scanmem                           # memory scanner (cheat-engine-like CLI)
    tldr

    ## Tools / useful cli
    swappy                            # snapshot editing tool
    tdf                               # cli pdf viewer
    tokei                             # project line counter
    yt-dlp-light

    ## TUI
    epy                               # ebook reader
    programmer-calculator

    ## Multimedia
    imv
    lowfi
    mpv

    ## Utilities
    entr                              # perform action when file change
    ffmpeg
    file                              # Show file information
    jq                                # JSON processor
    killall
    libnotify
    openssl
    pamixer                           # pulseaudio command line mixer
    p7zip                             # 7z archive tools
    poweralertd
    udiskie                           # Automounter for removable media
    unzip
    vulkan-tools                     # vulkaninfo; used by Lutris for GPU detection
    watchexec                        # run commands when files change
    wget
    wl-clipboard                      # clipboard utils for wayland (wl-copy, wl-paste)
    xdg-utils
  ];
}
