{
  config,
  lib,
  osConfig,
  pkgs,
  user,
  ...
}:
{
  home = {
    username = user;
    homeDirectory = "/home/${user}";
    stateVersion = "26.11";
  };

  desktop = {
    umbriel.enable = true;
    noctalia = {
      enable = true;
      storageKeyFile = osConfig.sops.secrets.noctalia_storage_key.path or null;
      settings = lib.mkIf (osConfig.wm.umbriel.enable or false) {
        # FIX: allow launcher to launch terminal apps; a hack until new release where ''umbriel msg spawn "$CMD"'' can be used.
        shell.launch_apps_custom_command = ''sh -c 'if [ -t 0 ]; then exec sh -c "$0"; else exec umbriel msg spawn "$0"; fi' "$CMD"'';
      };
      plugins = lib.mkMerge [
        {
          "noctalia/notes".settings.notes_dir = "${config.xdg.userDirs.documents}/notes";
          "noctalia/screen_recorder".settings = {
            audio_source = "both";
            color_range = "full";
            copy_to_clipboard = true;
            directory = "${config.xdg.userDirs.videos}/recordings";
            video_encoder = "gpu";
            video_codec = "h264";
            video_source = "focused";
            replay_enabled = true;
          };
          "thepunkoff/pomodoro" = { };
          "fel/ocr".extraPaths = with pkgs; [
            tesseract
            grim
            slurp
          ];
        }
        (lib.mkIf (osConfig.sys.printing.enable or false) {
          "andrewdems/printers" = {
            settings.poll_interval_seconds = 300;
            extraPaths = with pkgs; [ system-config-printer ];
          };
        })
      ];
    };
    theme.enable = true;
    wayland.enable = true;
  };

  cli = {
    btop.enable = true;
    core.enable = true;
    formatters.enable = true;
    git = {
      enable = true;
      user = {
        name = "cal";
        email = "sakphea05@gmail.com";
      };
    };
    neovim.enable = true;
    oh-my-posh.enable = true;
    scripts.enable = true;
    shell.zsh.enable = true;
    ssh.enable = true;
    yazi = {
      enable = true;
      terminalCmd = "${pkgs.kitty}/bin/kitty -1";
    };
  };

  gui = {
    browser.zen = {
      enable = true;
      chromeImports = lib.mkIf config.desktop.noctalia.enable [
        "${config.xdg.cacheHome}/noctalia/zen-browser/zen-userChrome.css"
      ];
      contentImports = lib.mkIf config.desktop.noctalia.enable [
        "${config.xdg.cacheHome}/noctalia/zen-browser/zen-userContent.css"
      ];
    };
    comms.enable = true;
    documents.enable = true;
    kitty.enable = true;
    mpv.enable = true;
  };
}
