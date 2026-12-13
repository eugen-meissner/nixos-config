{ config, ... }:
let
  cursor = config.home.pointerCursor;
in
{
  # Runs once on hyprland.start, replacing the old exec-once lines. The systemd
  # / dbus session bootstrap (dbus-update-activation-environment +
  # hyprland-session.target) is emitted by Home Manager's own startup hook
  # (wayland.windowManager.hyprland.systemd.enable).
  xdg.configFile."hypr/hyprland/autostart.lua".text = ''
    -- Autostart: runs once on hyprland.start, replacing the old exec-once
    -- lines. The home-manager dbus/systemd bootstrap is registered first by
    -- Home Manager's generated startup hook, so these run afterwards (same
    -- order as the previous config).

    hl.on("hyprland.start", function()
    	hl.exec_cmd("hyprlock")
    	hl.exec_cmd("hypridle")

    	hl.exec_cmd("nm-applet")
    	hl.exec_cmd("poweralertd")
    	hl.exec_cmd("wl-clip-persist --clipboard both")
    	hl.exec_cmd("wl-paste --watch cliphist store")
    	hl.exec_cmd("kanshi")
    	hl.exec_cmd("udiskie --automount --notify --smart-tray")
    	hl.exec_cmd("hyprctl setcursor ${cursor.name} ${toString cursor.size}")
    	hl.exec_cmd("restore-wallpaper")
    end)
  '';
}
