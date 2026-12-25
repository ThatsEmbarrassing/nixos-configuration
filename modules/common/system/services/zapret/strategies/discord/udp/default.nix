let
  readStrategyParams = import ../../../lib/readStrategyParams.nix;
in
{
  params = readStrategyParams ./strategy.txt;
}
