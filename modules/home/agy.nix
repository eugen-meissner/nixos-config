{ pkgs, ... }:
let
  agy = pkgs.stdenvNoCC.mkDerivation rec {
    pname = "antigravity-cli";
    version = "1.5.27";

    src = pkgs.fetchurl {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${version}-6126849739325440/linux-x64/cli_linux_x64.tar.gz";
      hash = "sha512-EOS2gcOI4CDVbyXgfBg41d7iojpXss02vDVMAqWNIStsvDsLfnE8is1pesHnQxervWCu67Y1GuIcOhWMfs74vg==";
    };

    sourceRoot = ".";
    dontBuild = true;
    # Binary is dynamically linked against glibc; nix-ld provides the loader.
    dontFixup = true;

    installPhase = ''
      runHook preInstall
      install -Dm755 antigravity "$out/bin/agy"
      runHook postInstall
    '';

    meta = {
      description = "Google Antigravity command-line coding agent";
      homepage = "https://antigravity.google";
      license = pkgs.lib.licenses.unfree;
      mainProgram = "agy";
      platforms = [ "x86_64-linux" ];
      sourceProvenance = [ pkgs.lib.sourceTypes.binaryNativeCode ];
    };
  };
in
{
  home.packages = [ agy ];

  # Updates are managed declaratively via this module.
  home.sessionVariables.AGY_CLI_DISABLE_AUTO_UPDATE = "1";
}
