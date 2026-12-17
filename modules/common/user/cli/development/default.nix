{ lib, ... }: {
  options.profiles.development.cli.enable = lib.mkEnableOption "cli modules for development" // {
    default = true;
  };

  imports = [
    ./git
    ./node

    ./direnv.nix
    ./packages.nix
    ./just.nix
  ];

}
