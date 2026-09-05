{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [ nwg-displays ];

  # Monitor setup. The Lua config has no `source` directive, so dynamic monitor
  # changes happen at runtime via kanshi / hyprctl instead of a sourced
  # monitors.conf. See hyprland/monitors.lua.
  xdg.configFile."hypr/hyprland/monitors.lua".text = ''
    -- Monitor setup.
    -- Fallback rule: any unlisted monitor gets its preferred mode, an
    -- automatic position and Hyprland-chosen scaling (auto scale gives 1.5 on
    -- the desktop 4K display and 1.0..1.25 on the laptop panel).
    -- Dynamic changes are applied at runtime with hyprctl or kanshi instead of
    -- a sourced monitors.conf (no longer available in the Lua config).

    hl.monitor({
    	output = "",
    	mode = "preferred",
    	position = "auto",
    	scale = "auto",
    })
  '';
}
