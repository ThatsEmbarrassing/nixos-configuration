{ lib, ... }: {
  options.profiles.dev.tui.enable = lib.mkEnableOption "development tui apps";

  imports = [
    ./sqlit.nix
    ./lazysql.nix
    ./lazydocker.nix
    ./opencode.nix
  ];
}
