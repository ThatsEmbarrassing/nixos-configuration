{
  config,
  lib,
  unstable,
  ...
}:
let
  cfg = config.profiles.dev.tui;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = [ unstable.sqlit-tui ];
  };
}
