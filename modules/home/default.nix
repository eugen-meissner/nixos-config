{ ... }:
{
  home.sessionPath = [ "$HOME/.local/bin" ];

  imports = [
    ./options.nix # typed host/capability options

    ./agy.nix # Google Antigravity CLI
    ./blue-light.nix # blue light filter
    ./btop.nix # resource monitor
    ./cava.nix # audio visualizer
    ./codex.nix # OpenAI Codex CLI
    ./cursor.nix # Cursor editor + agent CLI
    ./fastfetch/fastfetch.nix # fetch tool
    ./foot.nix # terminal
    ./fzf.nix # fuzzy finder
    ./ghostty/ghostty.nix # terminal
    ./git.nix # version control
    ./gtk.nix # fonts, GTK theme, cursor
    ./hyprland # window manager
    ./kanshi.nix # dynamic display profiles
    ./nix-search/nix-search.nix # TUI to search nixpkgs
    ./nvim.nix # neovim editor
    ./packages # CLI, dev, GUI, and Nix package sets
    ./rofi.nix # application launcher
    ./ssh.nix # ssh config
    ./superfile/superfile.nix # terminal file manager
    ./swaync/swaync.nix # notification daemon
    ./waybar # status bar
    ./waypaper.nix # GUI wallpaper picker
    ./xdg-mimes.nix # XDG MIME associations
    ./zen-browser.nix # Firefox-based browser
    ./zsh # shell
  ];
}
