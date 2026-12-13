{ ... }:
{
  home.sessionPath = [ "$HOME/.local/bin" ];

  imports = [
    ./options.nix                     # typed host/capability options
    ./audacious/audacious.nix         # music player
    ./zen-browser.nix                 # firefox based browser
    ./btop.nix                        # resouces monitor 
    ./bluetui.nix                     # bluetooth tui
    ./blue-light.nix                  # blue light filter
    ./cava.nix                        # audio visualizer
    ./cursor.nix
    ./codex.nix
    ./dbeaver.nix
    ./fastfetch/fastfetch.nix         # fetch tool
    ./foot.nix                        # terminal
    ./fzf.nix                         # fuzzy finder
    ./ghostty/ghostty.nix             # terminal
    ./git.nix                         # version control
    ./gtk.nix                         # gtk theme
    ./hyprland                        # window manager
    ./kanshi.nix
    ./nix-search/nix-search.nix       # TUI to search nixpkgs
    ./nvim.nix                        # neovim editor
    ./opencode.nix                    # AI coding agent
    ./packages                        # other packages
    ./rofi.nix
    ./rucola.nix                      # terminal note manager
    ./signal.nix                      # signal messenger
    ./ssh.nix                         # ssh config
    ./superfile/superfile.nix         # terminal file manager
    ./swaync/swaync.nix               # notification deamon
    ./waybar                          # status bar
    ./waypaper.nix                    # GUI wallpaper picker
    ./xdg-mimes.nix                   # xdg config
    ./yubikey-manager.nix
    ./zsh                             # shell
  ];
}
