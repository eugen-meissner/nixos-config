{
  description = "Eugens NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nur.url = "github:nix-community/NUR";
    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    maple-mono = {
      url = "github:subframe7536/maple-font/variable";
      flake = false;
    };

    rucola.url = "github:Linus-Mussmaecher/rucola";
    superfile.url = "github:yorukot/superfile";
    zen-browser.url = "github:0xc000022070/zen-browser-flake/beta";
  };

  outputs =
    { nixpkgs, self, ... }@inputs:
    let
      username = "em";
      system = "x86_64-linux";
      overlay = import ./overlays inputs;

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [ overlay ];
      };

      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            { nixpkgs.overlays = [ overlay ]; }
            ./hosts/${host}
          ];
          specialArgs = {
            inherit host inputs username;
          };
        };
    in
    {
      nixosConfigurations = {
        desktop = mkHost "desktop";
        laptop = mkHost "laptop";
      };

      packages.${system} = pkgs.local;

      formatter.${system} = pkgs.nixfmt;

      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          deadnix
          nixfmt
          nvd
          statix
        ];
      };

      checks.${system} = {
        formatting = pkgs.runCommand "check-formatting" { nativeBuildInputs = [ pkgs.nixfmt ]; } ''
          cd ${self}
          find . -name '*.nix' ! -name 'hardware-configuration.nix' -print0 \
            | xargs -0 nixfmt --check
          touch "$out"
        '';

        statix = pkgs.runCommand "check-statix" { nativeBuildInputs = [ pkgs.statix ]; } ''
          cd ${self}
          statix check -c statix.toml .
          touch "$out"
        '';

        deadnix = pkgs.runCommand "check-deadnix" { nativeBuildInputs = [ pkgs.deadnix ]; } ''
          cd ${self}
          deadnix --fail \
            --exclude hosts/desktop/hardware-configuration.nix hosts/laptop/hardware-configuration.nix \
            -- .
          touch "$out"
        '';

        architecture-guards =
          pkgs.runCommand "check-architecture-guards" { nativeBuildInputs = [ pkgs.ripgrep ]; }
            ''
              cd ${self}
              if rg -n 'mkForce' hosts/; then
                echo "ERROR: lib.mkForce found in hosts/. Move host invariants out of shared core modules instead." >&2
                exit 1
              fi
              if rg -n '\bhost\s*[!=]=' modules/; then
                echo "ERROR: Hostname branching found in modules/. Use typed options in modules/home/options.nix instead." >&2
                exit 1
              fi
              if rg -n 'nixpkgs-unstable\.legacyPackages' modules/ hosts/; then
                echo "ERROR: Direct nixpkgs-unstable.legacyPackages lookup found. Use pkgs.unstable from overlays/default.nix instead." >&2
                exit 1
              fi
              touch "$out"
            '';
      };
    };
}
