{
  config,
  lib,
  hostProfiles,
  ...
}:
let
  terminals = config.profiles.apps.terminals;

  isAvailable = name: name != "cosmic-terminal" || hostProfiles.profiles.gui.session == "cosmic";

  installed = builtins.filter isAvailable terminals.installed;

  ordered =
    lib.optionals (terminals.default != null && builtins.elem terminals.default installed) [
      terminals.default
    ]
    ++ builtins.filter (name: name != terminals.default) installed;

  entries = map (name: terminals.${name}.xdg.mime.entry) ordered;
in
{
  xdg.terminal-exec = lib.mkIf (entries != [ ]) {
    enable = true;
    settings.default = entries;
  };
}
