{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  host =
    if lib.hasInfix ":" config.host && !lib.hasPrefix "[" config.host then
      "[${config.host}]"
    else
      config.host;

  address = "${host}:${toString config.port}";
in
{
  options = {
    host = mkOption {
      type = types.nonEmptyStr;
      default = "127.0.0.1";
      description = "Proxy server hostname or IP address.";
    };

    port = mkOption {
      type = types.port;
      description = "Proxy server port.";
    };

    protocol = mkOption {
      type = types.enum [
        "http"
        "https"
        "socks5"
        "mixed"
      ];

      default = "mixed";

      description = ''
        Proxy server protocol.

        A mixed proxy accepts both HTTP and SOCKS5 connections
        on the same port.
      '';
    };

    excludes = mkOption {
      type = types.listOf types.str;

      default = [
        "localhost"
        "127.0.0.1"
        "::1"
      ];

      apply = lib.unique;
      description = "Hosts excluded from proxying.";
    };

    url = mkOption {
      type = types.str;
      readOnly = true;

      description = ''
        Default proxy URL.

        HTTP is preferred for mixed proxy servers.
      '';
    };

    http = mkOption {
      type = types.nullOr types.str;
      readOnly = true;

      description = ''
        HTTP or HTTPS proxy URL.
        Null if the server does not support HTTP proxying.
      '';
    };

    socks5 = mkOption {
      type = types.nullOr types.str;
      readOnly = true;

      description = ''
        SOCKS5 proxy URL.
        Null if the server does not support SOCKS5.
      '';
    };
  };

  config = {
    http =
      if config.protocol == "socks5" then
        null
      else if config.protocol == "https" then
        "https://${address}"
      else
        "http://${address}";

    socks5 =
      if
        builtins.elem config.protocol [
          "mixed"
          "socks5"
        ]
      then
        "socks5://${address}"
      else
        null;

    url = if config.http != null then config.http else config.socks5;
  };
}
