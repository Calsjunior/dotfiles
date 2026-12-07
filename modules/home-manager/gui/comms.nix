{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.equibop;
  jsonFormat = pkgs.formats.json { };
  configDir =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "${config.home.homeDirectory}/Library/Application Support"
    else
      config.xdg.configHome;

  settingsTargets = [
    {
      path = "${configDir}/equibop/settings.json";
      name = "equibop-settings";
      attrs = cfg.settings;
      mutable = cfg.mutableSettings;
    }
    {
      path = "${configDir}/equibop/settings/settings.json";
      name = "equicord-settings";
      attrs = cfg.equicord.settings;
      mutable = cfg.equicord.mutableSettings;
    }
  ];
in
{
  options.gui.comms.enable = lib.mkEnableOption "communication apps";

  options.programs.equibop = {
    mutableSettings = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Merge declarative Equibop settings into a writable settings.json during
        activation while keeping runtime changes made in the app.
      '';
    };

    equicord.mutableSettings = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Merge declarative Equicord settings into a writable settings/settings.json
        during activation while keeping runtime changes made in the app.
      '';
    };
  };

  config = lib.mkIf config.gui.comms.enable {
    home = {
      packages = with pkgs; [ telegram-desktop ];

      file = lib.mkMerge (
        map (
          item:
          lib.mkIf (item.mutable && item.attrs != { }) {
            "${item.path}".enable = false;
          }
        ) settingsTargets
      );

      activation.equibopMutableSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] (
        lib.concatMapStrings (
          item:
          lib.optionalString (item.mutable && item.attrs != { }) (
            lib.hm.generators.mkImpureConfigMerger {
              inherit pkgs;
              format = "json";
              empty = "{}";
              jqOperation = "$dynamic * $static";
              inherit (item) path;
              staticSettings = jsonFormat.generate item.name item.attrs;
              mode = "600";
            }
          )
        ) settingsTargets
      );
    };

    programs.equibop = {
      enable = true;
      mutableSettings = true;
      settings = {
        arRPC = true;
        hardwareVideoEncoding = true;
        minimizeToTray = true;
      };

      equicord = {
        mutableSettings = true;
        settings = {
          useQuickCss = true;
          enabledThemes = [ "discord-system24.css" ];
          plugins = {
            FakeNitro.enabled = true;
            VolumeBooster.enabled = true;
            BetterFolders.enabled = true;
          };
        };

        extraQuickCss = /* css */ ''
          [class*="winButtons"] {
            display: none !important;
          }
        '';
      };
    };
  };
}
