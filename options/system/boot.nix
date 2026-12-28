{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.boot;
in
{
  options.profiles.boot = {
    loader = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = "Bootloader to use.";
    };

    mode = mkOption {
      type = types.enum [
        "normal"
        "quiet"
        "debug"
      ];

      default = "normal";
      description = "Boot verbosity mode.";
    };

    kernel = mkOption {
      type = types.raw;
      default = pkgs.linuxPackages;
      defaultText = lib.literalExpression "pkgs.linuxPackages";
      description = "Linux kernel package set.";
    };

    splash.enable = lib.mkEnableOption "Plymouth boot splash";
    recovery.enable = lib.mkEnableOption "additional boot recovery tools";
  };

  config.assertions = [
    {
      assertion = cfg.mode == "debug" -> !cfg.splash.enable;
      message = "Debug boot mode requires the splash screen to be disabled.";
    }
  ];
}
