{
  lib,
  pkgs,
  username,
  ...
}:
let
  fallbackBg = "${pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom}/share/backgrounds/nixos/nix-wallpaper-simple-dark-gray_bottom.png";
  waypaperConfig = "/home/${username}/.config/waypaper/config.ini";

  updateLightdmBg = pkgs.writeShellApplication {
    name = "update-lightdm-bg";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.gnugrep
      pkgs.gnused
    ];
    text = ''
      CONFIG_FILE="${waypaperConfig}"
      WALLPAPER_PATH=""
      if [ -f "$CONFIG_FILE" ]; then
        WALLPAPER_PATH=$(grep '^wallpaper = ' "$CONFIG_FILE" | sed 's/^wallpaper = //' | tr -d ' ' || true)
        WALLPAPER_PATH=$(printf '%s\n' "$WALLPAPER_PATH" | sed "s|^~|/home/${username}|")
      fi
      if [ -z "$WALLPAPER_PATH" ] || [ ! -f "$WALLPAPER_PATH" ]; then
        WALLPAPER_PATH="${fallbackBg}"
      fi
      install -m 644 -D "$WALLPAPER_PATH" /etc/lightdm/background.png
    '';
  };
in
{
  services = {
    xserver = {
      enable = true;
      xkb.layout = "us";
    };

    displayManager = {
      autoLogin = {
        enable = true;
        user = username;
      };
    };
    xserver.displayManager.lightdm = {
      enable = true;
      background = "/etc/lightdm/background.png";
    };
    libinput = {
      enable = true;
    };
  };

  systemd.services.update-lightdm-bg = {
    description = "Update LightDM greeter background from active waypaper wallpaper";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = lib.getExe updateLightdmBg;
    };
  };

  systemd.paths.update-lightdm-bg = {
    description = "Watch waypaper config for wallpaper changes";
    wantedBy = [ "multi-user.target" ];
    pathConfig.PathChanged = waypaperConfig;
  };

  system.activationScripts.update-lightdm-bg = {
    deps = [ "users" ];
    text = lib.getExe updateLightdmBg;
  };

  # To prevent getting stuck at shutdown
  systemd.settings.Manager.DefaultTimeoutStopSec = "10s";
}
