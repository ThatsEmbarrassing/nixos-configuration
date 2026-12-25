let
  readStrategyParams = import ../../lib/readStrategyParams.nix;
in
{
  etc."zapret/strategies/youtube/hostlist.txt".source = ./hostlist.txt;

  params = readStrategyParams ./strategy.txt;
}
