{ config, lib, ... }:
{
  options.cli.btop.enable = lib.mkEnableOption "btop";

  config = lib.mkIf config.cli.btop.enable {
    programs.btop = {
      enable = true;
      settings = {
        color_theme = "gruvbox_dark_v2.theme";
        vim_keys = true;
        proc_tree = true;
      };
    };
  };
}
