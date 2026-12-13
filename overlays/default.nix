inputs: final: prev: {
  unstable = import inputs.nixpkgs-unstable {
    system = final.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };

  local = {
    antigravity-cli = final.callPackage ../pkgs/antigravity-cli.nix { };
    claude-code = final.callPackage ../pkgs/claude-code.nix {
      inherit (prev) claude-code;
    };
    codex = final.callPackage ../pkgs/codex.nix { };
    cursor-agent-cli = final.callPackage ../pkgs/cursor-agent-cli.nix { };
    superfile = final.callPackage ../pkgs/superfile.nix {
      superfile-src = inputs.superfile;
    };
    wowup = final.callPackage ../pkgs/wowup.nix { };
  };
}
