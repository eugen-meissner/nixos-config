{ pkgs, ... }:
{
  home.packages = with pkgs; [
    audacious
    chromium
    dbeaver-bin
    discord
    ledger-live-desktop
    linux-wallpaperengine
    lutris
    mupen64plus
    obs-studio
    prismlauncher
    rpcs3
    (retroarch.withCores (cores: with cores; [ ppsspp ]))
    pkgs.unstable.signal-desktop
    teamspeak6-client
    transmission_4-gtk
    thunderbird
    pkgs.unstable.zoom-us
  ];

  xdg.configFile."retroarch/system/PPSSPP/assets".source = "${pkgs.ppsspp}/share/ppsspp/assets";
}
