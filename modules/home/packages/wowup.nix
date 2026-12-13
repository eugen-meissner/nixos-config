{ pkgs, lib, ... }:
let
  version = "2.24.1";

  src = pkgs.fetchurl {
    url = "https://github.com/WowUp/WowUp.CF/releases/download/v${version}/WowUp-CF-${version}.AppImage";
    hash = "sha256-dK3fKTnS2jFAa3P0gI4WNjz8vbHaM7lOy+fBaD9vqxs=";
  };

  wowup = pkgs.appimageTools.wrapType2 {
    pname = "wowup";
    inherit version src;
    extraPkgs = p: with p; [ libsecret ];
    meta = {
      description = "World of Warcraft addon updater";
      homepage = "https://wowup.io";
      license = lib.licenses.gpl3Only;
      mainProgram = "wowup";
      platforms = [ "x86_64-linux" ];
    };
  };

  extracted = pkgs.appimageTools.extractType2 {
    pname = "wowup";
    inherit version src;
  };
in
{
  home.packages = [ wowup ];

  xdg.desktopEntries.wowup = {
    name = "WowUp CF";
    genericName = "World of Warcraft addon manager";
    comment = "World of Warcraft addon updater with CurseForge support";
    exec = "wowup --no-sandbox %U";
    icon = "${extracted}/wowup-cf.png";
    categories = [ "Game" ];
    terminal = false;
    settings = {
      StartupWMClass = "WowUp-CF";
    };
  };
}
