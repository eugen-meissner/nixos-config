{ pkgs, username, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/core
  ];

  services.udev.packages = [ pkgs.asdbctl ];

  # Company OpenVPN connections are managed from the network applet.
  networking.networkmanager.plugins = [ pkgs.networkmanager-openvpn ];
  environment.systemPackages = [ pkgs.openvpn ];

  # Route company DNS domains to the VPN while retaining LAN/Tailscale DNS.
  networking.networkmanager.dns = "systemd-resolved";
  services.resolved.enable = true;

  # This installation was first created with NixOS 25.05.
  system.stateVersion = "25.05";

  # Mesa provides the desktop OpenGL/Vulkan stack. ROCm's ICD allows
  # compute applications to use the AMD GPU as well.
  hardware.graphics.extraPackages = [
    pkgs.rocmPackages.clr.icd
  ];

  # Brother HL-L2350DW printing. Avahi discovers the printer over Wi-Fi;
  # brlaser also provides a model-specific driver for USB or legacy queues.
  services.printing = {
    enable = true;
    drivers = [ pkgs.brlaser ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  programs.system-config-printer.enable = true;

  # Apply ownership to the secondary drive after its filesystem is mounted.
  systemd.services.data-ownership = {
    description = "Prepare the data drive";
    wantedBy = [ "multi-user.target" ];
    requires = [ "mnt-data.mount" ];
    after = [ "mnt-data.mount" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.coreutils}/bin/install -d -m 0755 -o ${username} -g users /mnt/data /mnt/data/SteamLibrary";
      RemainAfterExit = true;
    };
  };

  home-manager.users.${username}.my = {
    terminal.fontSize = 14;
    hyprlock.layout = "desktop";
    waybar = {
      showDisk = true;
      showVpn = true;
      studioDisplayBrightness = true;
    };
    btop.rocmSupport = true;
  };
}
