{ pkgs, lib, ... }:
{
  imports = [
    ../shared/home.nix
  ];

  home.sessionVariables.PRIMARY_MONITOR = "eDP-1";

  cli.media.enable = true;

  desktop = {
    noctalia = {
      plugins = {
        "elijaharch/wl-screen-mirror".extraPaths = with pkgs; [ wl-mirror ];
        "noctalia/screen_recorder".settings.video_encoder = lib.mkForce "cpu";
      };
    };
  };
}
