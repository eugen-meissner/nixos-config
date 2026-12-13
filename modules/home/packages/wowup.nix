{ pkgs, ... }:
{
  home.packages = [ pkgs.local.wowup ];

  xdg.desktopEntries.wowup = {
    name = "WowUp CF";
    genericName = "World of Warcraft addon manager";
    comment = "World of Warcraft addon updater with CurseForge support";
    exec = "wowup --no-sandbox %U";
    icon = "${pkgs.local.wowup.passthru.extracted}/wowup-cf.png";
    categories = [ "Game" ];
    terminal = false;
    settings = {
      StartupWMClass = "WowUp-CF";
    };
  };
}
