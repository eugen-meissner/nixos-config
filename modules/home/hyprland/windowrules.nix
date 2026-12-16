{ ... }:
{
  # Window rules, workspace rules and layer rules. Rules are evaluated top to
  # bottom; the order mirrors the previous config.
  xdg.configFile."hypr/hyprland/windowrules.lua".text = ''
    -- Window rules, workspace rules and layer rules.
    -- Rules are evaluated top to bottom; the order mirrors the previous config.

    -- Floating / tiling by class
    hl.window_rule({ match = { class = "^(Viewnior)$" }, float = true })
    hl.window_rule({ match = { class = "^(imv)$" }, float = true })
    hl.window_rule({ match = { class = "^(mpv)$" }, float = true })
    hl.window_rule({ match = { class = "^(Aseprite)$" }, tile = true })
    hl.window_rule({ match = { class = "^(rofi)$" }, pin = true })
    hl.window_rule({ match = { class = "^(waypaper)$" }, pin = true })

    -- Floating and placement by title
    hl.window_rule({ match = { title = "^(Transmission)$" }, float = true })
    hl.window_rule({ match = { title = "^(Volume Control)$" }, float = true })
    hl.window_rule({ match = { title = "^(Firefox — Sharing Indicator)$" }, float = true })
    hl.window_rule({ match = { title = "^(Firefox — Sharing Indicator)$" }, move = { 0, 0 } })
    hl.window_rule({ match = { title = "^(Volume Control)$" }, size = { 700, 450 } })
    hl.window_rule({ match = { title = "^(Volume Control)$" }, move = { 40, "0.55 * monitor_h" } })
    hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, float = true })
    hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, opacity = "1.0 1.0" })
    hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, pin = true })

    -- Full opacity for media / image viewers
    hl.window_rule({ match = { title = "^(.*imv.*)$" }, opacity = "1.0 1.0" })
    hl.window_rule({ match = { title = "^(.*mpv.*)$" }, opacity = "1.0 1.0" })
    hl.window_rule({ match = { class = "^(Aseprite)$" }, opacity = "1.0 1.0" })
    hl.window_rule({ match = { class = "^(Unity)$" }, opacity = "1.0 1.0" })
    hl.window_rule({ match = { class = "^(zen)$" }, opacity = "1.0 1.0" })
    hl.window_rule({ match = { class = "^(evince)$" }, opacity = "1.0 1.0" })

    -- Open apps on their designated workspace
    hl.window_rule({ match = { class = "^(zen-beta)$" }, workspace = "1" })
    hl.window_rule({ match = { class = "^(evince)$" }, workspace = "3" })
    hl.window_rule({ match = { class = "^(Gimp-2.10)$" }, workspace = "4" })
    hl.window_rule({ match = { class = "^(Aseprite)$" }, workspace = "4" })
    hl.window_rule({ match = { class = "^(Audacious)$" }, workspace = "5" })
    hl.window_rule({ match = { class = "^(Spotify)$" }, workspace = "5" })
    hl.window_rule({ match = { class = "^(com.obsproject.Studio)$" }, workspace = "8" })
    hl.window_rule({ match = { class = "^(discord)$" }, workspace = "10" })
    hl.window_rule({ match = { class = "^(WebCord)$" }, workspace = "10" })

    -- Idle inhibit for media
    hl.window_rule({ match = { class = "^(mpv)$" }, idle_inhibit = "focus" })
    hl.window_rule({ match = { class = "^(firefox)$" }, idle_inhibit = "fullscreen" })

    -- Floating utility windows
    hl.window_rule({ match = { class = "^(org.gnome.Calculator)$" }, float = true })
    hl.window_rule({ match = { class = "^(waypaper)$" }, float = true })
    hl.window_rule({ match = { class = "^(zenity)$" }, float = true })
    hl.window_rule({ match = { class = "^(zenity)$" }, size = { 850, 500 } })
    hl.window_rule({ match = { class = "^(SoundWireServer)$" }, size = { 725, 330 } })
    hl.window_rule({ match = { class = "^(org.gnome.FileRoller)$" }, float = true })
    hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol)$" }, float = true })
    hl.window_rule({ match = { class = "^(SoundWireServer)$" }, float = true })
    hl.window_rule({ match = { class = "^(.sameboy-wrapped)$" }, float = true })

    -- GTK file chooser dialogs
    hl.window_rule({ match = { class = "^(file_progress)$" }, float = true })
    hl.window_rule({ match = { class = "^(confirm)$" }, float = true })
    hl.window_rule({ match = { class = "^(dialog)$" }, float = true })
    hl.window_rule({ match = { class = "^(download)$" }, float = true })
    hl.window_rule({ match = { class = "^(notification)$" }, float = true })
    hl.window_rule({ match = { class = "^(error)$" }, float = true })
    hl.window_rule({ match = { class = "^(confirmreset)$" }, float = true })
    hl.window_rule({ match = { title = "^(Open File)$" }, float = true })
    hl.window_rule({ match = { title = "^(File Upload)$" }, float = true })
    hl.window_rule({ match = { title = "^(branchdialog)$" }, float = true })
    hl.window_rule({ match = { title = "^(Confirm to replace files)$" }, float = true })
    hl.window_rule({ match = { title = "^(File Operation Progress)$" }, float = true })

    -- Zoom: float all auxiliary windows/overlays so Hyprland stops tiling them
    hl.window_rule({ match = { class = "^([Zz]oom.*)$" }, float = true })
    hl.window_rule({
      match = {
        class = "^([Zz]oom.*)$",
        title = "^(Zoom Workplace|Zoom Meeting|Meeting|.*'s Zoom Meeting)$",
      },
      tile = true,
    })
    hl.window_rule({
      match = {
        class = "^([Zz]oom.*)$",
        title = "^(|zoom|as_toolbar|annotate_toolbar|Annotation - Zoom|cpt_frame_xcb_window)$",
      },
      border_size = 0,
      no_shadow = true,
      no_blur = true,
      no_anim = true,
      no_initial_focus = true,
    })
    hl.window_rule({
      match = {
        class = "^([Zz]oom.*)$",
        title = "^(menu window|sub menu window|confirm window)$",
      },
      stay_focused = true,
    })

    -- Fully hide the xwayland video bridge window
    hl.window_rule({ match = { class = "^(xwaylandvideobridge)$" }, opacity = "0.0 override 0.0 override 0.0 override" })
    hl.window_rule({ match = { class = "^(xwaylandvideobridge)$" }, no_anim = true })
    hl.window_rule({ match = { class = "^(xwaylandvideobridge)$" }, no_initial_focus = true })
    hl.window_rule({ match = { class = "^(xwaylandvideobridge)$" }, max_size = { 1, 1 } })
    hl.window_rule({ match = { class = "^(xwaylandvideobridge)$" }, no_blur = true })

    -- "Smart gaps": no borders or rounding when a tiled workspace holds one window
    hl.window_rule({ match = { float = false, workspace = "w[t1]" }, border_size = 0, rounding = 0 })
    hl.window_rule({ match = { float = false, workspace = "w[tg1]" }, border_size = 0, rounding = 0 })
    hl.window_rule({ match = { float = false, workspace = "f[1]" }, border_size = 0, rounding = 0 })

    -- No gaps for single-window fullscreen-ish tiled workspaces
    hl.workspace_rule({ workspace = "w[t1]", gaps_out = 0, gaps_in = 0 })
    hl.workspace_rule({ workspace = "w[tg1]", gaps_out = 0, gaps_in = 0 })
    hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

    -- Dim behind launcher and control center layers
    hl.layer_rule({ match = { namespace = "rofi" }, dim_around = true })
    hl.layer_rule({ match = { namespace = "swaync-control-center" }, dim_around = true })
  '';
}
