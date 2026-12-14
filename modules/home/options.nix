{ lib, ... }:
{
  options.my = {
    terminal.fontSize = lib.mkOption {
      type = lib.types.ints.positive;
      default = 14;
      description = "Font size used by terminal emulators (foot, ghostty).";
    };

    hyprlock.layout = lib.mkOption {
      type = lib.types.enum [
        "desktop"
        "compact"
      ];
      default = "desktop";
      description = "Vertical layout preset for hyprlock elements.";
    };

    waybar = {
      showDisk = lib.mkEnableOption "disk usage widget in waybar";
      showBattery = lib.mkEnableOption "battery widget in waybar";
      showVpn = lib.mkEnableOption "NetworkManager VPN status and toggle widget in waybar";
      studioDisplayBrightness = lib.mkEnableOption "Apple Studio Display brightness widget in waybar";
    };

    btop.rocmSupport = lib.mkEnableOption "AMD ROCm GPU telemetry support in btop";
  };
}
