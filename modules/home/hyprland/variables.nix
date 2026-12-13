{ config, ... }:
let
  cursor = config.home.pointerCursor;
in
{
  # Global session environment (launched via systemd user environment). These
  # are exported to every process in the graphical session by home-manager, so
  # they intentionally live here and not only in Hyprland's hl.env.
  home.sessionVariables = {
    NIXOS_OZONE_WL = 1;
    __GL_GSYNC_ALLOWED = 0;
    __GL_VRR_ALLOWED = 0;
    SSH_AUTH_SOCK = "/run/user/1000/ssh-agent";
    DISABLE_QT5_COMPAT = 0;
    GDK_BACKEND = "wayland";
    ANKI_WAYLAND = 1;
    DIRENV_LOG_FORMAT = "";
    QT_AUTO_SCREEN_SCALE_FACTOR = 1;
    QT_WAYLAND_DISABLE_WINDOWDECORATION = 1;
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt5ct";
    QT_STYLE_OVERRIDE = "kvantum";
    MOZ_ENABLE_WAYLAND = 1;
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Hyprland";
    SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
    GTK_THEME = config.gtk.theme.name;
    GRIMBLAST_HIDE_CURSOR = 0;
  };

  # Shared Lua constants used by the Hyprland config modules.
  xdg.configFile."hypr/hyprland/variables.lua".text = ''
    -- Shared configuration values used across modules.
    return {
    	mainMod = "SUPER",
    }
  '';

  # Hyprland-scoped environment variables (complement home.sessionVariables
  # for the processes Hyprland spawns itself).
  xdg.configFile."hypr/hyprland/env_vars.lua".text = ''
    -- Environment variables exported by Hyprland to the applications it
    -- spawns. The full user environment is set by home-manager
    -- (home.sessionVariables); only Hyprland-facing variables are repeated
    -- here so the compositor always exports them regardless of how an
    -- application was launched.

    -- Cursor
    hl.env("XCURSOR_SIZE", "${toString cursor.size}")
    hl.env("HYPRCURSOR_SIZE", "${toString cursor.size}")
    hl.env("XCURSOR_THEME", "${cursor.name}")

    -- Qt / GTK
    hl.env("QT_QPA_PLATFORM", "wayland")
    hl.env("GDK_BACKEND", "wayland")
    hl.env("MOZ_ENABLE_WAYLAND", "1")

    -- Desktop session
    hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
    hl.env("XDG_SESSION_TYPE", "wayland")
    hl.env("XDG_SESSION_DESKTOP", "Hyprland")
  '';
}
