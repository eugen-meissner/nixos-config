{ inputs, pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    package = inputs.neovim-nightly-overlay.packages.${pkgs.stdenv.hostPlatform.system}.default;
    vimAlias = true;
    withRuby = true;
    withPython3 = true;
    initLua = ''
      require("config.lazy")
      require("config.keymaps")
      require("config.options")
    '';
  };
}
