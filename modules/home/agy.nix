{ pkgs, ... }:
{
  home.packages = [ pkgs.local.antigravity-cli ];

  # Updates are managed declaratively via this module.
  home.sessionVariables.AGY_CLI_DISABLE_AUTO_UPDATE = "1";
}
