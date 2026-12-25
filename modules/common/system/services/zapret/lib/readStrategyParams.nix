file:
let
  raw = builtins.readFile file;
  tokens = builtins.filter builtins.isString (builtins.split "[[:space:]]+" raw);
in
builtins.filter (s: s != "") tokens
