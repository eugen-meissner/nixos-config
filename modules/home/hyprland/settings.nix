{ ... }:
let
  palette = import ../palette.nix;
in
{
  # Visual / behaviour settings emitted as hl.config(...) Lua calls.
  xdg.configFile."hypr/hyprland/look_and_feel.lua".text = ''
    -- Look and feel: general, decoration, layout tuning, misc, render,
    -- xwayland. These are separate hl.config() calls; each merges into the
    -- running config.

    hl.config({
    	general = {
    		layout = "dwindle",
    		gaps_in = 0,
    		gaps_out = 0,
    		border_size = 2,
    		col = {
    			active_border = { colors = { "rgb(${palette.stripHash palette.fg})", "rgb(${palette.stripHash palette.borderActiveDim})" }, angle = 45 },
    			inactive_border = "0x00000000",
    		},
    	},
    })

    hl.config({
    	decoration = {
    		rounding = 0,
    		blur = {
    			enabled = true,
    			size = 3,
    			passes = 2,
    			brightness = 1,
    			contrast = 1.4,
    			ignore_opacity = true,
    			noise = 0,
    			new_optimizations = true,
    			xray = true,
    		},
    		shadow = {
    			enabled = true,
    			offset = { 0, 2 },
    			range = 20,
    			render_power = 3,
    			color = "rgba(00000055)",
    		},
    	},
    })

    -- Animations are intentionally disabled (matches the previous config). The
    -- per-leaf curve/animation table is omitted because a globally disabled
    -- animation section renders it inert.
    hl.config({
    	animations = {
    		enabled = false,
    	},
    })

    hl.config({
    	dwindle = {
    		force_split = 2,
    		preserve_split = true,
    		split_width_multiplier = 1.0,
    		use_active_for_splits = true,
    		special_scale_factor = 1.0,
    	},
    })

    hl.config({
    	master = {
    		new_status = "master",
    		special_scale_factor = 1,
    	},
    })

    hl.config({
    	misc = {
    		disable_hyprland_logo = true,
    		always_follow_on_dnd = true,
    		layers_hog_keyboard_focus = true,
    		animate_manual_resizes = false,
    		enable_swallow = true,
    		focus_on_activate = true,
    		middle_click_paste = false,
    	},
    })

    hl.config({
    	render = {
    		new_render_scheduling = false,
    	},
    })

    hl.config({
    	xwayland = {
    		force_zero_scaling = true,
    	},
    })

    hl.config({
    	binds = {
    		movefocus_cycles_fullscreen = true,
    	},
    })
  '';

  xdg.configFile."hypr/hyprland/input.lua".text = ''
    -- Keyboard and pointer input configuration.

    hl.config({
    	input = {
    		kb_layout = "us",
    		numlock_by_default = true,
    		repeat_delay = 300,
    		follow_mouse = 0,
    		float_switch_override_focus = 0,
    		mouse_refocus = 0,
    		sensitivity = 0,
    		touchpad = {
    			natural_scroll = true,
    		},
    	},
    })
  '';
}
