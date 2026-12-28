{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    mkEnableOption
    mkOption
    mkPackageOption
    types
    ;

  cfg = config.profiles.development.runtimes.node;
in
{
  options.profiles.development.runtimes.node = {
    mode = mkOption {
      type = types.enum [
        "off"
        "user"
        "project"
      ];

      default = "off";
      description = "Node.js runtime provisioning mode.";
    };

    package = mkPackageOption pkgs "nodejs" {
      default = "nodejs_24";
      extraDescription = ''
        Determines the Node.js version used by the development environment.
        Has no effect if `node.mode` is not `user`.
      '';
    };

    npm = {
      prefix = mkOption {
        type = types.nonEmptyStr;
        default = "npm";
        description = ''
          Directory name for npm data and cache.
          Has no effect if `node.mode` is not `user`.
        '';
      };

      minReleaseDays = mkOption {
        type = types.ints.unsigned;
        default = 7;
        description = "Minimum age of npm package releases in days.";
      };
    };

    deps.prisma_7.enable = mkEnableOption "Prisma 7 ORM";
  };

  config.assertions = [
    {
      assertion = cfg.deps.prisma_7.enable -> cfg.mode == "user";

      message = ''
        Global Prisma installation requires Node.js user mode.
      '';
    }
  ];
}
