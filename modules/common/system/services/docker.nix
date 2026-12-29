{ lib, pkgs, ... }: {
  options.profiles.containers.engine = lib.mkOption {
    type = lib.types.nullOr (lib.types.enum [ "docker" ]);
  };

  config.virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;

    package = pkgs.docker_29;
  };
}
