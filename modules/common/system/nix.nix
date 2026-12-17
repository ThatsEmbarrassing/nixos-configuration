_: {
  nix = {
    gc.automatic = false;

    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      warn-dirty = false;
      fallback = true;
      connect-timeout = 5;
      max-jobs = 2;
      cores = 4;
    };
  };

}
