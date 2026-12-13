{
  config,
  lib,
  osConfig,
  dotfilesPath,
  pkgs,
  ...
}:
{
  options.desktop.umbriel.enable = lib.mkEnableOption "umbriel configs";

  config = lib.mkIf config.desktop.umbriel.enable {
    assertions = [
      {
        assertion = osConfig.wm.umbriel.enable;
        message = "Home Manager umbriel requires system-level umbriel (wm.umbriel.enable = true).";
      }
    ];

    home.packages = with pkgs; [
      hyprpicker
    ];

    xdg.configFile."umbriel".source =
      config.lib.file.mkOutOfStoreSymlink "${dotfilesPath}/config/umbriel";
  };
}
