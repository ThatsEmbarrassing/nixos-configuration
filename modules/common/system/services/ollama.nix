{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.profiles.ai.backend = lib.mkOption {
    type = lib.types.nullOr (lib.types.enum [ "ollama" ]);
  };

  config.services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;

    loadModels = config.profiles.ai.models;

    environmentVariables = {
      OLLAMA_MAX_LOADED_MODELS = "1";
      OLLAMA_NUM_PARALLEL = "1";
      OLLAMA_KEEP_ALIVE = "5m";
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
    };
  };
}
