{
  claude-code,
  fetchurl,
  stdenvNoCC,
}:
let
  version = "2.1.201";
  platform = "${stdenvNoCC.hostPlatform.node.platform}-${stdenvNoCC.hostPlatform.node.arch}";
in
claude-code.overrideAttrs (
  _finalAttrs: _previousAttrs: {
    inherit version;
    src = fetchurl {
      url = "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/${version}/${platform}/claude";
      hash = "sha256-o0gJpoOf3v/yG5NH1/tba1jmqcwgil5ihT8pyD6xB6M=";
    };
  }
)
