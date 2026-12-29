{ lib, pkgs, ... }:
let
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
  options.profiles.network.zapret.strategies = lib.mkOption {
    type = lib.types.listOf (
      lib.types.enum [
        "youtube"
        "discord/tcp"
        "discord/udp"
      ]
    );
  };

  config.environment = {
    inherit etc;

    systemPackages = with pkgs; [ zapret ];
  };

  config.services.zapret = {
    inherit params;

    enable = true;
    udpSupport = true;
    httpSupport = false;
    udpPorts = [
      "50000:50099"
      "19294:19344"
    ];
  };
}
