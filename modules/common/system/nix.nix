_: {
  nix = {
    gc.automatic = false;
    optimise.automatic = true;

    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      warn-dirty = false;
      fallback = true;
      connect-timeout = 1;
      max-jobs = 2;
      cores = 4;
    };
  };

}
