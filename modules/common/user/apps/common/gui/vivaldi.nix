_: {
  programs.vivaldi = {
    enable = true;

    commandLineArgs = [
      "--proxy-server=http://127.0.0.1:2080"
    ];
  };
}
