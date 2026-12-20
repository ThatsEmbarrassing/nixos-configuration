{
  pkgs,
  lib,
  ...
}:
{
  options.profiles.dev.runtimes.node = {
    enable = lib.mkEnableOption "Enable NodeJS environment";

    package = lib.mkPackageOption pkgs "nodejs" { default = "nodejs_24"; };

    npm = {
      prefix = lib.mkOption {
        type = lib.types.str;
        default = "npm";
        description = "Directory for global packages installed via npm";
      };

      minReleaseDays = lib.mkOption {
        type = lib.types.ints.unsigned;
        default = 7;
        description = "Minimum release days since the latest package's release";
      };
    };

    deps.prisma.enable = lib.mkEnableOption "Prisma ORM";
  };

  imports = [
    ./npm.nix
    ./prisma.nix
  ];

}
