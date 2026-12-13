{ config, ... }:
{
  imports = [
    ../shared/home.nix
  ];

  home = {
    sessionVariables.PRIMARY_MONITOR = "DP-1";
    file.".ignore".text = ''
      games
    '';
  };

  cli.ollama.enable = true;

  gui.gaming = {
    enable = true;
    lutris.gamePath = "${config.home.homeDirectory}/games/library";
  };
}
