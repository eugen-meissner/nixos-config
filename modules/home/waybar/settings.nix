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
  vpnSignal = 9;
  vpnWidget = lib.getExe (
    pkgs.writeShellApplication {
      name = "waybar-vpn";
      runtimeInputs = with pkgs; [
        jq
        libnotify
        networkmanager
        procps
        util-linux
      ];
      text = ''
        state_file="''${XDG_RUNTIME_DIR:-/tmp}/waybar-vpn.state"
        lock_file="''${XDG_RUNTIME_DIR:-/tmp}/waybar-vpn.lock"

        signal_waybar() {
          pkill -RTMIN+${toString vpnSignal} -u "$UID" -x 'waybar|\.waybar-wrapped' || true
        }

        get_active_vpn() {
          local type state name
          while IFS=: read -r type state name; do
            if [[ "$type" == "vpn" ]]; then
              printf '%s\t%s\n' "$state" "''${name//\\:/:}"
              return 0
            fi
          done < <(nmcli -t -f TYPE,STATE,NAME connection show --active 2>/dev/null || true)
          return 1
        }

        get_default_vpn() {
          local config_file="''${XDG_CONFIG_HOME:-$HOME/.config}/waybar-vpn"
          if [[ -r "$config_file" ]]; then
            local configured
            IFS= read -r configured < "$config_file" || true
            if [[ -n "$configured" ]]; then
              printf '%s\n' "$configured"
              return 0
            fi
          fi

          local type name
          while IFS=: read -r type name; do
            if [[ "$type" == "vpn" ]]; then
              printf '%s\n' "''${name//\\:/:}"
              return 0
            fi
          done < <(nmcli -t -f TYPE,NAME connection show 2>/dev/null || true)
          return 1
        }

        emit_json() {
          local text="$1" tooltip="$2" class="$3"
          jq -nc --arg text "$text" --arg tooltip "$tooltip" --arg class "$class" \
            '{text: $text, tooltip: $tooltip, class: $class}'
        }

        case "''${1:-status}" in
          status)
            if [[ -f "$state_file" ]]; then
              IFS=$'\t' read -r pending_action pending_name < "$state_file" || true
              if [[ -n "''${pending_action:-}" ]]; then
                emit_json "󰖂" "VPN: ''${pending_name:-VPN} (''${pending_action}...)" "connecting"
                exit 0
              fi
            fi

            if active=$(get_active_vpn); then
              IFS=$'\t' read -r state name <<< "$active"
              if [[ "$state" == "activated" ]]; then
                emit_json "󰒘" "VPN: $name (connected)"$'\n'"Click to disconnect · Right-click for editor" "connected"
              else
                emit_json "󰖂" "VPN: $name ($state...)" "connecting"
              fi
            elif name=$(get_default_vpn); then
              emit_json "󰦞" "VPN: $name (disconnected)"$'\n'"Click to connect · Right-click for editor" "disconnected"
            else
              emit_json "󰦞" $'No VPN profile configured\nRight-click for NetworkManager editor' "disconnected"
            fi
            ;;
          toggle)
            exec 9>"$lock_file"
            flock -n 9 || exit 0
            trap 'rm -f "$state_file"; signal_waybar' EXIT

            if active=$(get_active_vpn); then
              IFS=$'\t' read -r _ name <<< "$active"
              printf 'disconnecting\t%s\n' "$name" > "$state_file"
              signal_waybar
              if ! err=$(nmcli connection down "$name" 2>&1); then
                notify-send -u normal "VPN" "Failed to disconnect $name: $err" || true
              fi
            elif name=$(get_default_vpn); then
              printf 'connecting\t%s\n' "$name" > "$state_file"
              signal_waybar
              if ! err=$(nmcli connection up "$name" 2>&1); then
                notify-send -u critical "VPN" "Failed to connect $name: $err" || true
              fi
            else
              notify-send -u normal "VPN" "No NetworkManager VPN profile found." || true
            fi
            ;;
        esac
      '';
    }
  );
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
      ++ lib.optional waybarCfg.showVpn "custom/vpn"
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
  // lib.optionalAttrs waybarCfg.showVpn {
    "custom/vpn" = {
      return-type = "json";
      format = "{}";
      align = 0.5;
      justify = "center";
      exec = "${vpnWidget} status";
      interval = 3;
      signal = vpnSignal;
      exec-on-event = false;
      on-click = "${vpnWidget} toggle";
      on-click-right = "nm-connection-editor";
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
