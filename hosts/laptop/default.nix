{
  config,
  pkgs,
  username,
  ...
}:
let
  ollamaPackage = pkgs.ollama-vulkan;
in
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/core
  ];

  # This installation was first created with NixOS 24.05.
  system.stateVersion = "24.05";

  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
    (intel-vaapi-driver.override { enableHybridCodec = true; })
    libva-vdpau-driver
    libvdpau-va-gl
  ];

  environment.systemPackages = with pkgs; [
    acpi
    brightnessctl
    cpupower-gui
    ollamaPackage
    powertop
    yt-dlp
  ];

  services = {
    ollama = {
      enable = true;
      package = ollamaPackage;
    };

    power-profiles-daemon.enable = false;
    tlp.enable = true;

    upower = {
      enable = true;
      percentageLow = 20;
      percentageCritical = 5;
      percentageAction = 3;
      criticalPowerAction = "PowerOff";
    };

    tlp.settings = {
      CPU_ENERGY_PERF_POLICY_ON_AC = "power";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 1;

      CPU_HWP_DYN_BOOST_ON_AC = 1;
      CPU_HWP_DYN_BOOST_ON_BAT = 1;

      PLATFORM_PROFILE_ON_AC = "performance";
      PLATFORM_PROFILE_ON_BAT = "performance";

      INTEL_GPU_MIN_FREQ_ON_AC = 500;
      INTEL_GPU_MIN_FREQ_ON_BAT = 500;
    };
  };

  powerManagement.cpuFreqGovernor = "performance";

  boot = {
    initrd = {
      availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "usbhid"
        "hid_generic"
        "i915"
      ];
      kernelModules = [ "i915" ];
    };

    kernelModules = [ "acpi_call" ];
    extraModulePackages = with config.boot.kernelPackages; [
      acpi_call
      cpupower
    ];
  };

  home-manager.users.${username}.my = {
    terminal.fontSize = 12;
    hyprlock.layout = "compact";
    waybar.showBattery = true;
  };
}
