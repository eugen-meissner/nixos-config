{ pkgs, ... }:
let
  palette = import ../palette.nix;
  cssVars = ''
    :root {
        --bg-primary: ${palette.bg};
        --bg-secondary: ${palette.bgAlt};
        --bg-button: ${palette.bgElev};
        --bg-button-hover: ${palette.borderSoft};
        --text-primary: ${palette.textPrimary};
        --text-disabled: ${palette.textDisabled};
        --border-color: ${palette.border};
        --priority-low: ${palette.fgDim};
        --priority-normal: ${palette.fg};
        --priority-critical: ${palette.critical};
        --transition-standard: 0.15s ease-in-out;
    }
  '';
in
{
  home.packages = [ pkgs.swaynotificationcenter ];

  xdg.configFile."swaync/style.css".text = cssVars + "\n" + builtins.readFile ./style.css;
  xdg.configFile."swaync/config.json".source = ./config.json;
}
