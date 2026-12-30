{ config, lib, ... }:
let
  mkProxyOption = import ../proxy/lib/mkProxyOption.nix {
    inherit config lib;
  };
in
{
  imports = [
    (import ./lib/mkAppOptions.nix {
      name = "browsers";
      description = "browser";
      withDefault = true;
    })
  ];

  options.profiles.apps.browsers.proxy = mkProxyOption {
    description = "Proxy server inherited by installed browsers.";
  };
}
