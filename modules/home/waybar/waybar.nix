{ inputs, pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    # Waybar 0.16.0+ supports Hyprland 0.55+'s Lua IPC dispatch syntax.
    package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.waybar;
    systemd = {
      enable = true;
      targets = [ "hyprland-session.target" ];
    };
  };

  systemd.user.services.waybar.Service.RestartSec = 2;
}
