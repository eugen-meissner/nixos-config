{ pkgs, lib, ... }:
let
  version = "2.23.1";

  src = pkgs.fetchurl {
    url = "https://github.com/WowUp/WowUp/releases/download/v${version}/WowUp-${version}.AppImage";
    hash = "sha256-BJgTnupkEKaGBRwyUOfaZqIGSUp86thzNs7tqTTwb0c=";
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
    name = "WowUp";
    genericName = "World of Warcraft addon manager";
    comment = "World of Warcraft addon updater";
    exec = "wowup --no-sandbox %U";
    icon = "${extracted}/wowup.png";
    categories = [ "Game" ];
    terminal = false;
    settings = {
      StartupWMClass = "WowUp";
    };
  };
}
