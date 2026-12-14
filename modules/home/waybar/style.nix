{ ... }:
let
  palette = import ../palette.nix;
  fgRgba = palette.rgba palette.fgRgb;
in
{
  programs.waybar.style = ''
    * {
      border: none;
      border-radius: 0px;
      padding: 0;
      margin: 0;
      font-family: Maple Mono;
      font-weight: bold;
      opacity: 1;
      font-size: 18px;
    }

    window#waybar {
      background: ${palette.bg};
      border-bottom: 1px solid ${fgRgba "0.18"};
    }

    tooltip {
      background: ${palette.bgAlt};
      border: 1px solid ${fgRgba "0.2"};
    }
    tooltip label {
      margin: 5px;
      color: ${palette.fg};
    }

    #workspaces {
      padding-left: 10px;
    }
    #workspaces button {
      color: ${fgRgba "0.45"};
      padding: 0 8px;
      margin-right: 6px;
    }
    #workspaces button.empty {
      color: ${fgRgba "0.3"};
    }
    #workspaces button.active {
      background: ${palette.fg};
      color: ${palette.bg};
    }
    #workspaces button:hover {
      background: ${fgRgba "0.12"};
      color: ${palette.fg};
    }

    #clock {
      color: ${palette.fg};
      letter-spacing: 0.08em;
    }

    #tray {
      margin-left: 8px;
      color: ${palette.fg};
    }
    #tray menu {
      background: ${palette.bgAlt};
      border: 1px solid ${palette.fg};
      padding: 8px;
    }
    #tray menuitem {
      padding: 1px;
    }

    #wireplumber, #custom-studio-display-brightness, #custom-blue-light, #network, #custom-vpn, #disk, #battery, #language, #custom-notification, #custom-power-menu {
      padding-left: 4px;
      padding-right: 4px;
      margin-right: 10px;
      color: ${palette.fg};
    }

    #wireplumber, #custom-blue-light, #language, #custom-notification {
      margin-left: 12px;
    }

    #custom-blue-light.on {
      color: ${palette.yellow};
    }

    #custom-blue-light.off {
      color: ${palette.fg};
    }

    #custom-blue-light {
      min-width: 24px;
      padding-left: 0;
      padding-right: 0;
    }

    #custom-vpn {
      min-width: 24px;
      padding-left: 0;
      padding-right: 0;
    }

    #custom-vpn.connected {
      color: ${palette.cyan};
    }

    #custom-vpn.connecting {
      color: ${palette.yellow};
    }

    #custom-vpn.disconnected {
      color: ${palette.textDisabled};
    }

    #custom-power-menu {
      padding-right: 2px;
      margin-right: 5px;
    }

    #custom-launcher {
      font-size: 20px;
      color: ${palette.fg};
      font-weight: bold;
      margin-left: 14px;
      padding-right: 12px;
    }
  '';
}
