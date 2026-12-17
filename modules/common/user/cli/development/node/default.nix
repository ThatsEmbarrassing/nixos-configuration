{
  pkgs,
  lib,
  ...
}:
{
  options.profiles.development.cli.node = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable NodeJS environment";
    };

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.nodejs_24;
      description = "NodeJS package";
    };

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

  imports = [
    ./npm.nix
    ./prisma.nix
  ];

}
