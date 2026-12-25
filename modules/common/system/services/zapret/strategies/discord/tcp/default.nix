let
  readStrategyParams = import ../../../lib/readStrategyParams.nix;
in
{
  etc = {
    "zapret/strategies/discord/tcp/hostlist.txt".source = ./hostlist.txt;
    "zapret/strategies/discord/tcp/files/4pda.bin".source = ./files/4pda.bin;
  };

  params = readStrategyParams ./strategy.txt;
}
