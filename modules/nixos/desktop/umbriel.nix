{ config, lib, ... }:
{
  options.wm.umbriel.enable = lib.mkEnableOption "umbriel window manager";

  config = lib.mkIf config.wm.umbriel.enable {
    programs.umbriel.enable = true;
    services.displayManager.defaultSession = lib.mkDefault "umbriel";
  };
}
