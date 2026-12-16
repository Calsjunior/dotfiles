{
  config,
  ...
}:
{
  imports = [
    ../shared/configuration.nix
    ./hardware-configuration.nix
  ];

  boot.loader = {
    efi.canTouchEfiVariables = true;
    efi.efiSysMountPoint = "/boot";
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      configurationLimit = 5;
    };
  };

  sops.secrets.wg_private_key_ares = { };

  sys = {
    appimage.enable = true;
    dm.ly.autologin = true;
    gaming.enable = true;
    hardware = {
      nvidia = {
        enable32Bit = true;
        enable = true;
        prime = {
          enable = false;
        };
      };
      rgb.enable = true;
    };
    network = {
      enable = true;
      warp = {
        enable = true;
        autostart = false;
        gateways = [ "192.168.0.1" ];
        privateKeyFile = config.sops.secrets.wg_private_key_ares.path;
        reserved = [
          107
          43
          226
        ];
      };
    };
    printing.enable = true;
    swap = {
      enable = true;
      sizeMiB = 8 * 1024;
    };
  };
}
