# window manager module should always define
# services.displayManager.defaultSession so that other modules can reference
# it.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.wm.umbriel.enable = lib.mkEnableOption "umbriel window manager";

  config = lib.mkIf config.wm.umbriel.enable {
    programs.umbriel = {
      enable = true;
      package = pkgs.umbriel.overrideAttrs (old: {
        # FIX: keep the bar visible when a scratchpad is open over fullscreen, will remove once merged
        postPatch = (old.postPatch or "") + ''
          substituteInPlace src/output/output.cpp --replace-fail \
          'const bool above = fullscreenCoversOutput();' \
          'const bool above = fullscreenCoversOutput() && (m_server->scratchpadManager() == nullptr || m_server->scratchpadManager()->activeOn(this).empty());'
        '';
      });
    };

    services.displayManager.defaultSession = lib.mkDefault "umbriel";
  };
}
