{
  pkgs,
  config,
  lib,
  ...
}:
let
  cfg = config.profiles.dev.runtimes.node;
in
{
  config = lib.mkIf (cfg.enable && cfg.deps.prisma.enable) {
    home.packages = with pkgs; [
      prisma_7
      prisma-engines_7
    ];

    home.sessionVariables =
      let
        prismaEngines = pkgs.prisma-engines_7;
      in
      {
        PRISMA_QUERY_ENGINE_LIBRARY = "${prismaEngines}/lib/libquery_engine.node";
        PRISMA_QUERY_ENGINE_BINARY = "${prismaEngines}/bin/query-engine";
        PRISMA_SCHEMA_ENGINE_BINARY = "${prismaEngines}/bin/schema-engine";
      };
  };
}
