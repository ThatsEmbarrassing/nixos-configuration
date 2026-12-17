{ lib, ... }: {
  options.profiles.development.tui.enable = lib.mkEnableOption "development tui apps" // {
    default = true;
  };

  imports = [
    ./sqlit.nix
    ./lazysql.nix
    ./lazydocker.nix
    ./opencode.nix
  ];
}
