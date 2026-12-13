{
  config,
  lib,
  pkgs,
  ...
}:
let
  palette = import ../palette.nix;
  waybarCfg = config.my.waybar;
  studioDisplaySignal = 8;
  studioDisplayBrightness = lib.getExe (
    pkgs.writeShellApplication {
      name = "studio-display-brightness";
      runtimeInputs = with pkgs; [
        asdbctl
        procps
        util-linux
        zenity
      ];
      text = ''
        get_brightness() {
          local response
          response=$(asdbctl get 2>/dev/null) || return 1
          [[ "$response" =~ ^brightness[[:space:]]([0-9]{1,3})$ ]] || return 1
          printf '%s\n' "''${BASH_REMATCH[1]}"
        }

        change_brightness() {
          flock "$XDG_RUNTIME_DIR/studio-display-brightness.lock" asdbctl "$@"
          pkill -RTMIN+${toString studioDisplaySignal} -u "$UID" -x 'waybar|\.waybar-wrapped' || true
        }

        case "$1" in
          status)
            level=$(get_brightness) || exit 0
            printf '%s%%\n' "$level"
            ;;
          up|down)
            change_brightness "$1" --step 2
            ;;
          slider)
            level=$(get_brightness) || exit 0
            selection=$(zenity --scale --title="Studio Display" --text="Brightness (%)" \
              --min-value=0 --max-value=100 --value="$level" --ok-label=Apply) || exit 0
            change_brightness set "$selection"
            ;;
        esac
      '';
    }
  );
in
{
  programs.waybar.settings.mainBar = {
    position = "top";
    layer = "top";
    height = 28;
    margin-top = 0;
    margin-bottom = 0;
    margin-left = 0;
    margin-right = 0;
    modules-left = [
      "custom/launcher"
      "hyprland/workspaces"
      "tray"
    ];
    modules-center = [ "clock" ];
    modules-right =
      lib.optional waybarCfg.showDisk "disk"
      ++ [ "wireplumber" ]
      ++ lib.optional waybarCfg.studioDisplayBrightness "custom/studio-display-brightness"
      ++ [
        "custom/blue-light"
        "network"
      ]
      ++ lib.optional waybarCfg.showBattery "battery"
      ++ [
        "hyprland/language"
        "custom/notification"
        "custom/power-menu"
      ];
    clock = {
      calendar = {
        format = {
          today = "<span color='${palette.fg}'><b>{}</b></span>";
        };
      };
      format = "  {:%H:%M}";
      tooltip = "true";
      tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
      format-alt = "  {:%d/%m}";
    };
    "hyprland/workspaces" = {
      active-only = false;
      all-outputs = false;
      disable-scroll = true;
      format = "{name}";
      on-click = "activate";
      sort-by-number = true;
    };
    disk = {
      format = "<span foreground='${palette.orange}'>󰋊 </span>{percentage_used}%";
      interval = 60;
      on-click-right = "hyprctl eval 'hl.dispatch(hl.dsp.exec_cmd(\"kitty --override font_size=14 --title float_kitty btop\", {float = true, center = true, size = {950, 650}}))'";
    };
    network = {
      format-wifi = "<span foreground='${palette.magenta}'> </span> {signalStrength}%";
      format-ethernet = "<span foreground='${palette.magenta}'>󰀂 </span>";
      tooltip-format = "Connected to {essid} {ifname} via {gwaddr}";
      format-linked = "{ifname} (No IP)";
      format-disconnected = "<span foreground='${palette.magenta}'>󰖪 </span>";
    };
    tray = {
      icon-size = 20;
      spacing = 8;
    };
    wireplumber = {
      format = "<span foreground='${palette.blue}'> </span> {volume}%";
      format-muted = "<span foreground='${palette.blue}'> </span> {volume}%";
      scroll-step = 2;
      on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      on-click-right = "hyprctl eval 'hl.dispatch(hl.dsp.exec_cmd(\"ghostty -e wiremix\", {float = true, center = true, size = {950, 650}}))'";
    };
    "custom/blue-light" = {
      return-type = "json";
      format = "{}";
      align = 0.5;
      justify = "center";
      exec = "blue-light-status";
      interval = 2;
      on-click = "blue-light-toggle";
      on-click-right = "systemctl --user restart wlsunset.service";
    };
    "hyprland/language" = {
      tooltip = true;
      tooltip-format = "Keyboard layout";
      format = "<span foreground='${palette.fg}'> </span> {}";
      format-en = "US";
      on-click = "hyprctl switchxkblayout at-translated-set-2-keyboard next";
    };
    "custom/launcher" = {
      format = "";
      on-click = "random-wallpaper";
      tooltip = "true";
      tooltip-format = "Random Wallpaper";
    };
    "custom/notification" = {
      tooltip = true;
      tooltip-format = "Notifications";
      format = "{icon}";
      format-icons = {
        notification = "<span foreground='${palette.fg}'><sup></sup></span>";
        none = "";
        dnd-notification = "<span foreground='${palette.fg}'><sup></sup></span>";
        dnd-none = "";
        inhibited-notification = "<span foreground='${palette.fg}'><sup></sup></span>";
        inhibited-none = "";
        dnd-inhibited-notification = "<span foreground='${palette.fg}'><sup></sup></span>";
        dnd-inhibited-none = "";
      };
      return-type = "json";
      exec-if = "which swaync-client";
      exec = "swaync-client -swb";
      on-click = "swaync-client -t -sw";
      on-click-right = "swaync-client -d -sw";
      escape = true;
    };
    "custom/power-menu" = {
      tooltip = true;
      tooltip-format = "Power menu";
      format = "<span foreground='${palette.critical}'> </span>";
      on-click = "power-menu";
    };
  }
  // lib.optionalAttrs waybarCfg.showBattery {
    battery = {
      format = "<span foreground='${palette.yellow}'>{icon}</span> {capacity}%";
      format-icons = [
        " "
        " "
        " "
        " "
        " "
      ];
      format-charging = "<span foreground='${palette.yellow}'> </span>{capacity}%";
      format-full = "<span foreground='${palette.yellow}'> </span>{capacity}%";
      format-warning = "<span foreground='${palette.yellow}'> </span>{capacity}%";
      interval = 5;
      states = {
        warning = 20;
      };
      format-time = "{H}h{M}m";
      tooltip = true;
      tooltip-format = "{time}";
    };
  }
  // lib.optionalAttrs waybarCfg.studioDisplayBrightness {
    "custom/studio-display-brightness" = {
      exec = "${studioDisplayBrightness} status";
      interval = 5;
      signal = studioDisplaySignal;
      exec-on-event = false;
      format = "<span foreground='${palette.yellow}'>󰃠 </span>{}";
      tooltip-format = "Studio Display brightness\nScroll to adjust · Right-click for slider";
      on-scroll-up = "${studioDisplayBrightness} up";
      on-scroll-down = "${studioDisplayBrightness} down";
      on-click-right = "${studioDisplayBrightness} slider";
    };
  };
}
