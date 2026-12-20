_: {
  imports = [
    ./directories.nix
    ./mime.nix
    ./terminal.nix
  ];

  xdg = {
    enable = true;
    localBinInPath = true;
  };
}
