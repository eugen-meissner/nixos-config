{ ... }:
{
  programs.waybar = {
    enable = true;
    systemd = {
      enable = true;
      targets = [ "hyprland-session.target" ];
    };
  };

  systemd.user.services.waybar.Service.RestartSec = 2;
}
