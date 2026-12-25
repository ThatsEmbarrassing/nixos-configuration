{ lib, ... }:
let
  nameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];

  strategies = [
    (import ./strategies/youtube/default.nix)
    (import ./strategies/discord/tcp/default.nix)
    (import ./strategies/discord/udp/default.nix)
  ];

  mkEtc =
    strategies:
    lib.attrsets.mergeAttrsList (map (el: el.etc) (builtins.filter (el: el ? etc) strategies));
  mkParams =
    strategies:
    lib.flatten (
      lib.imap0 (i: v: if i == 0 then v else [ "--new" ] ++ v) (
        map (el: el.params) (builtins.filter (el: el ? params) strategies)
      )
    );

  etc = mkEtc strategies;
  params = mkParams strategies;
in
{
  environment = { inherit etc; };

  networking = {
    inherit nameservers;

    networkmanager.dns = "systemd-resolved";
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSOverTLS = "true";
      Domains = [ "~." ];
    };
  };

  services.zapret = {
    inherit params;

    enable = true;
    udpSupport = true;
    udpPorts = [
      "50000:50099"
      "19294:19344"
    ];
  };
}
