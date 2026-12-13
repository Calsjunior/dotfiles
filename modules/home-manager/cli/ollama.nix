{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.cli.ollama.enable = lib.mkEnableOption "ollama and related tools";

  config = lib.mkIf config.cli.ollama.enable {
    services.ollama = {
      enable = true;
      package = pkgs.ollama-cuda;
      environmentVariables = {
        OLLAMA_CONTEXT_LENGTH = "32768";
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_KV_CACHE_TYPE = "q8_0";
        OLLAMA_KEEP_ALIVE = "1m";
      };
    };

    programs.opencode = {
      enable = true;
      settings = {
        model = "ollama/gemma4:12b";
        provider.ollama = {
          npm = "@ai-sdk/openai-compatible";
          name = "Ollama";
          options.baseURL = "http://127.0.0.1:11434/v1";
          models = {
            "qwen3.5:9b" = {
              name = "Qwen 3.5 9B";
              limit = {
                context = 32768;
                output = 8192;
              };
            };
            "gemma4:12b" = {
              name = "Gemma 4 12B";
              limit = {
                context = 32768;
                output = 8192;
              };
            };
          };
        };
      };
    };
  };
}
