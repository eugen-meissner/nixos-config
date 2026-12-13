{ pkgs, ... }:
{
  home.packages = [
    pkgs.code-cursor
    pkgs.local.cursor-agent-cli
  ];
}
