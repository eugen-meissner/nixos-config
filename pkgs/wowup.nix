{
  appimageTools,
  fetchurl,
  lib,
}:
let
  version = "2.24.1";

  src = fetchurl {
    url = "https://github.com/WowUp/WowUp.CF/releases/download/v${version}/WowUp-CF-${version}.AppImage";
    hash = "sha256-dK3fKTnS2jFAa3P0gI4WNjz8vbHaM7lOy+fBaD9vqxs=";
  };

  extracted = appimageTools.extractType2 {
    pname = "wowup";
    inherit version src;
  };
in
appimageTools.wrapType2 {
  pname = "wowup";
  inherit version src;
  extraPkgs = p: [ p.libsecret ];
  passthru = {
    inherit extracted;
  };
  meta = {
    description = "World of Warcraft addon updater";
    homepage = "https://wowup.io";
    license = lib.licenses.gpl3Only;
    mainProgram = "wowup";
    platforms = [ "x86_64-linux" ];
  };
}
