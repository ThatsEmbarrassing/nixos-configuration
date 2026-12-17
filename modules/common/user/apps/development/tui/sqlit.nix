{
  config,
  lib,
  unstable,
  ...
}:
let
  cfg = config.profiles.development.tui;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = [ unstable.sqlit-tui ];
  };
}
