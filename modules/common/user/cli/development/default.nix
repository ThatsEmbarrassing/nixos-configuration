{ lib, ... }: {
  options.profiles.dev.cli.enable = lib.mkEnableOption "cli modules for development";

  imports = [
    ./git

    ./direnv.nix
    ./packages.nix
    ./just.nix
  ];

}
