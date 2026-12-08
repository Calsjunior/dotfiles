{
  config,
  lib,
  ...
}:
let
  cfg = config.sys.hardware.nvidia;
in
{
  options.sys.hardware.nvidia = {
    enable = lib.mkEnableOption "nvidia drivers";

    enable32Bit = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable 32-bit graphics support.";
    };

    open = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Use NVIDIA's open kernel modules (Turing or newer GPU only).";
    };

    prime = {
      enable = lib.mkEnableOption "Enable PRIME Hybrid Offload";
      intelBusId = lib.mkOption {
        type = lib.types.str;
        default = "";
      };
      nvidiaBusId = lib.mkOption {
        type = lib.types.str;
        default = "";
      };
    };
  };

  config = lib.mkIf cfg.enable {
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.graphics = {
      enable = true;
      enable32Bit = cfg.enable32Bit;
    };
    hardware.nvidia = {
      open = cfg.open;
      nvidiaSettings = true;
      powerManagement.enable = true;
      powerManagement.finegrained = cfg.prime.enable;

      prime = lib.mkIf cfg.prime.enable {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        intelBusId = cfg.prime.intelBusId;
        nvidiaBusId = cfg.prime.nvidiaBusId;
      };
    };

    services.udev.extraRules = lib.mkIf cfg.prime.enable /* bash */ ''
      # Remove NVIDIA USB xHCI Host Controller, if present
      ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{power/control}="auto", ATTR{remove}="1"
      # Remove NVIDIA USB Type-C UCSI, if present
      ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{power/control}="auto", ATTR{remove}="1"
      # Remove NVIDIA Audio, if present
      ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{power/control}="auto", ATTR{remove}="1"
    '';
  };
}
