{
  fetchurl,
  installShellFiles,
  lib,
  stdenvNoCC,
}:
# Use the complete upstream release while nixpkgs trails the latest version.
stdenvNoCC.mkDerivation rec {
  pname = "codex";
  version = "0.177.4";

  src = fetchurl {
    url = "https://github.com/openai/codex/releases/download/rust-v${version}/codex-package-x86_64-unknown-linux-musl.tar.gz";
    hash = "sha256-VyPFHHFTLtSxT4QqE3ixZi7IkxZGE/Y5qmGmvbEySOk=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [ installShellFiles ];
  dontBuild = true;
  # Preserve upstream's package layout and checksummed runtime files.
  # The voice helper uses the system's enabled nix-ld support.
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    cp -a bin codex-package.json codex-path codex-resources "$out/"
    export HOME="$TMPDIR"
    installShellCompletion --cmd codex \
      --bash <("$out/bin/codex" completion bash) \
      --fish <("$out/bin/codex" completion fish) \
      --zsh <("$out/bin/codex" completion zsh)
    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    "$out/bin/codex" --version | grep -Fx "codex-cli ${version}"
  '';

  meta = {
    description = "OpenAI Codex command-line coding agent";
    homepage = "https://github.com/openai/codex";
    license = lib.licenses.asl20;
    mainProgram = "codex";
    platforms = [ "x86_64-linux" ];
  };
}
