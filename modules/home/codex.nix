{ pkgs, ... }:
{
  home.packages = [ pkgs.local.codex ];

  home.sessionVariables = {
    PLAYWRIGHT_MCP_EXECUTABLE_PATH = "${pkgs.chromium}/bin/chromium";
  };
}
