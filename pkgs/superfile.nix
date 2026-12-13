{
  buildGoModule,
  go_1_26,
  lib,
  makeWrapper,
  poppler-utils,
  superfile-src,
}:
let
  pdfPreviewDeps = [ poppler-utils ];
in
# Build superfile using buildGoModule to handle dependencies properly;
# avoids vendor directory issues with the upstream flake build.
(buildGoModule.override { go = go_1_26; }) {
  pname = "superfile";
  version = "1.5.0";
  src = superfile-src;
  vendorHash = "sha256-9hVKhAGpmAi17wtX970rBSKjozq67ZxBmDRt5gUS37A=";
  nativeBuildInputs = [ makeWrapper ];
  postFixup = ''
    wrapProgram $out/bin/superfile \
      --prefix PATH : ${lib.makeBinPath pdfPreviewDeps}
  '';
  doCheck = false;
}
