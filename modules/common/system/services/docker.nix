{ pkgs, ... }: {
  virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;

    package = pkgs.docker_29;
  };
}
