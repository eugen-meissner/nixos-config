{ config, ... }:
let
  palette = import ../palette.nix;
  isCompact = config.my.hyprlock.layout == "compact";
  yPos =
    if isCompact then
      {
        userBox = "120";
        time = "-25";
        date = "-225";
        username = "134";
        input = "50";
      }
    else
      {
        userBox = "270";
        time = "-150";
        date = "-350";
        username = "284";
        input = "200";
      };
in
{
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
        fractional_scaling = 0;
      };

      background = [
        {
          path = "screenshot";

          color = "rgba(0, 0, 0, 255)";
          blur_passes = 2;
          vibrancy_darkness = 0.0;
        }
      ];

      shape = [
        # User box
        {
          size = "300, 50";

          rounding = 0;
          border_size = 2;
          color = "rgba(17, 24, 17, 0.33)";
          border_color = "rgba(156, 238, 168, 0.95)";

          position = "0, ${yPos.userBox}";
          halign = "center";
          valign = "bottom";
        }
      ];

      label = [
        # Time
        {
          text = ''cmd[update:1000] echo "$(date +'%k:%M')"'';

          font_size = 115;
          font_family = "Maple Mono Bold";

          shadow_passes = 3;
          color = "rgba(200, 232, 200, 0.9)";

          position = "0, ${yPos.time}";
          halign = "center";
          valign = "top";
        }
        # Date
        {
          text = ''cmd[update:1000] echo "- $(date +'%A, %B %d') -"'';

          font_size = 18;
          font_family = "Maple Mono";

          shadow_passes = 3;
          color = "rgba(156, 238, 168, 0.9)";

          position = "0, ${yPos.date}";
          halign = "center";
          valign = "top";
        }
        # Username
        {
          text = "  $USER";

          font_size = 15;
          font_family = "Maple Mono Bold";

          color = "rgba(156, 238, 168, 1)";

          position = "0, ${yPos.username}";
          halign = "center";
          valign = "bottom";
        }
      ];

      input-field = [
        {
          size = "300, 50";
          rounding = 0;
          outline_thickness = 2;

          dots_spacing = 0.4;

          font_color = "rgba(200, 232, 200, 0.9)";
          font_family = "Maple Mono Bold";

          outer_color = "rgba(156, 238, 168, 0.95)";
          inner_color = "rgba(17, 24, 17, 0.33)";
          check_color = "rgba(156, 238, 168, 0.95)";
          fail_color = "rgba(240, 113, 107, 0.95)";
          capslock_color = "rgba(216, 200, 120, 0.95)";
          bothlock_color = "rgba(216, 200, 120, 0.95)";

          hide_input = false;
          fade_on_empty = false;
          placeholder_text = ''<i><span foreground="#${palette.fg}">Enter Password</span></i>'';

          position = "0, ${yPos.input}";
          halign = "center";
          valign = "bottom";
        }
      ];

      animation = [ "inputFieldColors, 0" ];
    };
  };
}
