{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.gui.gaming;

  mangohud = {
    package = pkgs.mangohud;
    env = {
      MANGOHUD = "1";
      MANGOHUD_CONFIG = "fps,cpu_temp,gpu_temp,ram,toggle_hud=grave,no_display";
    };
  };

  proton = {
    package = pkgs.proton-ge-bin;
    env = {
      PROTON_ENABLE_NVAPI = "1";
      PROTON_ENABLE_WAYLAND = "1"; # native Wayland, could break some games
    };
  };

  sdlWayland = {
    SDL_VIDEO_DRIVER = "wayland,x11";
    SDL_VIDEODRIVER = "wayland,x11";
  };

in
{
  options.gui.gaming = {
    enable = lib.mkEnableOption "Lutris, MangoHud and gaming tools";

    lutris.gamePath = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "/mnt/hdd/games/library";
      description = "Optional game directory used by Lutris.";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.lutris = {
      enable = true;
      extraPackages = [
        pkgs.gamemode
        mangohud.package
      ];
      protonPackages = [ proton.package ];
      defaultWinePackage = proton.package;

      # Steam can't see Lutris's extraPackages, so it gets its own copy.
      steamPackage = pkgs.steam.override {
        extraPkgs = _: [ mangohud.package ];
        extraEnv.STEAM_EXTRA_COMPAT_TOOLS_PATHS = lib.makeSearchPathOutput "steamcompattool" "" [
          proton.package
        ];
      };

      runners = {
        wine.settings.system.env = proton.env // {
          DXVK_STATE_CACHE_PATH = "${config.home.homeDirectory}/.cache/dxvk";
          DXVK_HUD = "0";
        };

        steam.settings = {
          runner.args = "-silent";
          system.env = proton.env // mangohud.env // sdlWayland;
        };

        linux.settings.system.env = sdlWayland;
      };
    };

    xdg.configFile."lutris/system.yml".text = lib.generators.toYAML { } {
      system = {
        disable_runtime = true;
        mangohud = (mangohud.env.MANGOHUD or "0") == "1";
        gamemode = true;
        env = {
          __GL_SHADER_DISK_CACHE_PATH = "${config.home.homeDirectory}/.cache/nvidia";
        }
        // mangohud.env;
      }
      // lib.optionalAttrs (cfg.lutris.gamePath != null) {
        game_path = cfg.lutris.gamePath;
      };
    };
  };
}
