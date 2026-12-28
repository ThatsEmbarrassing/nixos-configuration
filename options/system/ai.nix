{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.ai;
in
{
  options.profiles.ai = {
    enable = mkOption {
      type = types.bool;
      readOnly = true;
      description = "Whether a local AI backend is enabled.";
    };

    backend = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = "Local AI inference backend.";
    };

    acceleration = mkOption {
      type = types.enum [
        "auto"
        "cpu"
        "cuda"
        "rocm"
        "vulkan"
      ];

      default = "auto";
      description = "Hardware acceleration backend.";
    };

    models = mkOption {
      type = types.listOf types.nonEmptyStr;
      default = [ ];
      apply = lib.unique;
      description = "AI models to provision.";
    };

    modelsDirectory = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = "Custom model storage directory.";
    };

    host = mkOption {
      type = types.nonEmptyStr;
      default = "127.0.0.1";
      description = "Local inference server address.";
    };

    port = mkOption {
      type = types.ints.between 1 65535;
      default = 11434;
      description = "Local inference server port.";
    };
  };

  config = {
    profiles.ai.enable = cfg.backend != null;

    assertions = [
      {
        assertion = cfg.models != [ ] -> cfg.enable;
        message = "AI models require an inference backend.";
      }
    ];
  };
}
