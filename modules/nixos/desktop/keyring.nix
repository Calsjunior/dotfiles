{ config, lib, ... }:
let
  cfg = config.desktop.keyring;
in
{
  options.desktop.keyring = {
    enable = lib.mkEnableOption "Secret Service provider (gnome-keyring)";
    unlockOnLogin = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "PAM services that unlock the keyring with the login password.";
    };
  };

  config = lib.mkIf cfg.enable {
    services.oo7.enable = true;
    security.pam.services = lib.genAttrs cfg.unlockOnLogin (_: {
      oo7.enable = true;
    });
  };
}
