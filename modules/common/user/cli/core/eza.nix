_: {
  programs.eza = {
    enable = true;
    icons = "auto";
    git = true;
    enableZshIntegration = true;
  };

  programs.zsh.shellAliases = {
    ls = "eza --tree -l -U -L 2 --no-user --ignore-glob=node_modules";
  };
}
