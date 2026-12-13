{ pkgs, ... }:
let
  dotnetCombined = pkgs.dotnetCorePackages.combinePackages [
    pkgs.dotnetCorePackages.sdk_8_0
    pkgs.dotnetCorePackages.sdk_9_0
    pkgs.dotnetCorePackages.sdk_10_0
  ];
  codelldb = pkgs.writeShellScriptBin "codelldb" ''
    exec ${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb "$@"
  '';
  latexindent = pkgs.writeShellScriptBin "latexindent" ''
    exec ${pkgs.texlivePackages.latexindent}/bin/latexindent "$@"
  '';
in
{
  home.packages = with pkgs; [
    djlint
    gcc
    gdb
    gnumake
    go
    gopls
    gofumpt
    gotools
    delve
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
    pkgs.local.claude-code
    pkgs.unstable.opencode
    nodejs_latest
    prettier
    typescript
    typescript-language-server
    vscode-langservers-extracted
    yarn
    python3
    python312Packages.ipython
    dotnetCombined
    exercism
    pkgs.unstable.roslyn-ls
    lua-language-server
    stylua
    tailwindcss-language-server
    netcoredbg
    codelldb
    terraform
    terraform-ls
    texlab
    latexindent
  ];

  home.sessionVariables = {
    DOTNET_ROOT = "${dotnetCombined}/share/dotnet";
    DOTNET_ROOT_X64 = "${dotnetCombined}/share/dotnet";
  };
}
