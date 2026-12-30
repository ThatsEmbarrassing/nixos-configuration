{ config, lib, ... }:
let
  proxyName = config.profiles.proxy.environment;

  server = if proxyName != null then config.profiles.proxy.servers.${proxyName} else null;

  httpProxy =
    if server == null then
      null
    else if server.http != null then
      server.http
    else
      server.socks5;

  allProxy =
    if server == null then
      null
    else if server.socks5 != null then
      server.socks5
    else
      server.http;
in
{
  config = lib.mkIf (server != null) {
    home.sessionVariables = {
      http_proxy = httpProxy;
      https_proxy = httpProxy;
      all_proxy = allProxy;
      no_proxy = lib.concatStringsSep "," server.excludes;
    };
  };
}
