{
  pkgs,
  ...
}:
let
  studioDisplayRecover = pkgs.writeShellApplication {
    name = "studio-display-recover";
    runtimeInputs = [ pkgs.hyprland ];
    text = ''
      # Force the GPU and Studio Display adapter to retrain the DP link.
      hyprctl dispatch dpms off DP-2 || true
      sleep 2
      hyprctl dispatch dpms on DP-2 || true
    '';
  };
in
{
  home.packages = [ studioDisplayRecover ];

  # Keybindings translated 1:1 from the previous hyprlang config; order is
  # preserved because Hyprland executes binds top to bottom.
  xdg.configFile."hypr/hyprland/keybindings.lua".text = ''
    -- Keybindings. Translated 1:1 from the previous hyprlang config; order is
    -- preserved because Hyprland executes binds top to bottom.
    local vars = require("hyprland/variables")
    local mod = vars.mainMod

    -- show keybinds list
    hl.bind(mod .. " + F1", hl.dsp.exec_cmd("show-keybinds"))

    -- terminals
    hl.bind(mod .. " + Return", hl.dsp.exec_cmd("foot"))
    hl.bind("ALT + Return", hl.dsp.exec_cmd("foot", { float = true, size = { 1111, 700 } }))
    hl.bind(mod .. " + SHIFT + Return", hl.dsp.exec_cmd("foot", { fullscreen = true }))

    -- apps
    hl.bind(mod .. " + B", hl.dsp.exec_cmd("env MOZ_ENABLE_WAYLAND=1 zen-beta", { workspace = "1 silent" }))
    hl.bind(mod .. " + Q", hl.dsp.window.close())
    hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
    hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
    hl.bind(mod .. " + Space", hl.dsp.exec_cmd("toggle-float"))
    hl.bind(mod .. " + SHIFT + D", hl.dsp.exec_cmd("webcord --enable-features=UseOzonePlatform --ozone-platform=wayland"))
    hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("SoundWireServer", { workspace = "5 silent" }))
    hl.bind(mod .. " + Escape", hl.dsp.exec_cmd("hyprlock"))
    hl.bind("ALT + Escape", hl.dsp.exec_cmd("hyprlock"))
    hl.bind(mod .. " + SHIFT + Escape", hl.dsp.exec_cmd("power-menu"))
    hl.bind(mod .. " + P", hl.dsp.window.pseudo())
    hl.bind(mod .. " + X", hl.dsp.layout("togglesplit"))
    hl.bind(mod .. " + T", hl.dsp.exec_cmd("toggle-oppacity"))
    hl.bind(mod .. " + E", hl.dsp.exec_cmd("foot -e superfile"))
    hl.bind(mod .. " + D", hl.dsp.exec_cmd("rofi -show drun"))
    hl.bind("ALT + E", hl.dsp.exec_cmd("foot -e superfile", { float = true, size = { 1111, 700 } }))
    hl.bind(mod .. " + SHIFT + B", hl.dsp.exec_cmd("toggle-waybar"))
    hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
    -- Blind recovery if the Studio Display stops showing video.
    hl.bind(mod .. " + CTRL + R", hl.dsp.exec_cmd("studio-display-recover"))
    hl.bind(mod .. " + C", hl.dsp.exec_cmd("hyprpicker -a"))
    hl.bind(mod .. " + W", hl.dsp.exec_cmd("wallpaper-picker"))
    hl.bind(mod .. " + SHIFT + W", hl.dsp.exec_cmd("waypaper", { float = true, size = { 925, 615 } }))
    hl.bind(mod .. " + N", hl.dsp.exec_cmd("swaync-client -t -sw"))
    hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd("missioncenter", { workspace = "9" }))
    hl.bind(mod .. " + equal", hl.dsp.exec_cmd("woomer"))

    -- screenshots
    hl.bind(mod .. " + S", hl.dsp.exec_cmd("screenshot copy area"))
    hl.bind("Print", hl.dsp.exec_cmd("screenshot copy area"))
    hl.bind("SHIFT + Print", hl.dsp.exec_cmd("screenshot save area"))
    hl.bind("CTRL + Print", hl.dsp.exec_cmd("screenshot copy active"))
    hl.bind("CTRL + SHIFT + Print", hl.dsp.exec_cmd("screenshot save active"))
    hl.bind(mod .. " + Print", hl.dsp.exec_cmd("screenshot save output"))
    hl.bind(mod .. " + SHIFT + Print", hl.dsp.exec_cmd("screenshot edit area"))

    -- switch focus (arrows and vim keys); also raise the window above its
    -- floating/tiled siblings, mirroring the legacy duplicate binds
    local dirs = {
    	{ "left", "h", "l" },
    	{ "right", "l", "r" },
    	{ "up", "k", "u" },
    	{ "down", "j", "d" },
    }
    for _, d in ipairs(dirs) do
    	hl.bind(mod .. " + " .. d[1], hl.dsp.focus({ direction = d[3] }))
    	hl.bind(mod .. " + " .. d[2], hl.dsp.focus({ direction = d[3] }))
    	hl.bind(mod .. " + " .. d[1], hl.dsp.window.alter_zorder({ mode = "top" }))
    	hl.bind(mod .. " + " .. d[2], hl.dsp.window.alter_zorder({ mode = "top" }))
    end

    -- focus floating vs tiled windows
    hl.bind("CTRL + ALT + up", hl.dsp.focus({ window = "floating" }))
    hl.bind("CTRL + ALT + down", hl.dsp.focus({ window = "tiled" }))

    -- switch workspace
    for i = 1, 10 do
    	hl.bind(mod .. " + " .. (i % 10), hl.dsp.focus({ workspace = i }))
    end

    -- move active window to a workspace (without switching to it)
    for i = 1, 10 do
    	hl.bind(mod .. " + SHIFT + " .. (i % 10), hl.dsp.window.move({ workspace = i, follow = false }))
    end
    hl.bind(mod .. " + CTRL + c", hl.dsp.window.move({ workspace = "empty", follow = true }))

    -- move window in direction
    for _, d in ipairs(dirs) do
    	hl.bind(mod .. " + SHIFT + " .. d[1], hl.dsp.window.move({ direction = d[3] }))
    	hl.bind(mod .. " + SHIFT + " .. d[2], hl.dsp.window.move({ direction = d[3] }))
    end

    -- resize active window (arrows and vim keys)
    for _, d in ipairs({ { "left", -80, 0 }, { "right", 80, 0 }, { "up", 0, -80 }, { "down", 0, 80 } }) do
    	hl.bind(mod .. " + CTRL + " .. d[1], hl.dsp.window.resize({ x = d[2], y = d[3], relative = true }))
    end
    for _, d in ipairs({ { "h", -80, 0 }, { "j", 0, 80 }, { "k", 0, -80 }, { "l", 80, 0 } }) do
    	hl.bind(mod .. " + CTRL + " .. d[1], hl.dsp.window.resize({ x = d[2], y = d[3], relative = true }))
    end

    -- move active window (arrows and vim keys)
    for _, d in ipairs({ { "left", -80, 0 }, { "right", 80, 0 }, { "up", 0, -80 }, { "down", 0, 80 } }) do
    	hl.bind(mod .. " + ALT + " .. d[1], hl.dsp.window.move({ x = d[2], y = d[3], relative = true }))
    end
    for _, d in ipairs({ { "h", -80, 0 }, { "j", 0, 80 }, { "k", 0, -80 }, { "l", 80, 0 } }) do
    	hl.bind(mod .. " + ALT + " .. d[1], hl.dsp.window.move({ x = d[2], y = d[3], relative = true }))
    end

    -- media and volume controls
    hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
    hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
    hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
    hl.bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"))

    -- scroll through workspaces
    hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }))
    hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e+1" }))

    -- mouse bindings: move / resize windows
    hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
    hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
  '';
}
