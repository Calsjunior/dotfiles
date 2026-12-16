{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sys.hardware.rgb;
in
{
  options.sys.hardware.rgb = {
    enable = lib.mkEnableOption "RGB lighting via OpenRGB at boot";

    devices = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "ENE DRAM" ];
      description = "OpenRGB device names or index strings (e.g. \"0\", \"ENE DRAM\").";
    };

    mode = lib.mkOption {
      type = lib.types.str;
      default = "static";
      description = "OpenRGB lighting mode passed to --mode.";
    };

    color = lib.mkOption {
      type = lib.types.str;
      default = "383838";
      description = "6-digit hex RGB color without leading # passed to --color.";
    };

    extraModules = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Additional kernel modules to load alongside i2c-dev.";
    };
  };

  config = lib.mkIf cfg.enable {
    hardware.i2c.enable = true;
    boot.kernelModules = [ "i2c-dev" ] ++ cfg.extraModules;

    systemd.services.ram-rgb = {
      description = "Set RGB lighting color via OpenRGB";
      wantedBy = [ "multi-user.target" ];
      after = [ "systemd-modules-load.service" ];
      serviceConfig = {
        Type = "oneshot";
        StateDirectory = "openrgb";
        Environment = "HOME=/var/lib/openrgb";
        ExecStart = map (
          dev:
          ''${pkgs.openrgb}/bin/openrgb --noautoconnect --device "${dev}" --mode ${cfg.mode} --color ${cfg.color}''
        ) cfg.devices;
      };
    };
  };
}
